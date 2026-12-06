# Decentraland SDK7 notes for a boss-fight scene

From docs.decentraland.org, read 2026-11-24. Marked **[unverified]** where the API name was not confirmed on a docs page; check https://docs.decentraland.org/llms.txt or the `decentraland/sdk-skills` skills before relying on it.

## Setup
- Node ≥ 20. `npx @dcl/sdk-commands init` (default `scene-template`). Upgrade: `npm i @dcl/sdk@latest`.
- Files: `scene.json`, `src/index.ts` (`export function main() {}`), `assets/`, `.dclignore`. `src/` and `node_modules/` are not uploaded.
- Entities created in code don't show in Creator Hub canvas; only when running. `engine.getEntityOrNullByName('Name')` gets editor-placed entities.
- Creator Hub Script component: class with `constructor(public src: string, public entity: Entity, ...)`, `start()`, `update(dt)`.

## Core ECS
```ts
import { engine, Transform, GltfContainer, MeshRenderer, MeshCollider } from '@dcl/sdk/ecs'
import { Vector3, Quaternion, Color4 } from '@dcl/sdk/math'

const boss = engine.addEntity()
Transform.create(boss, { position: Vector3.create(8, 0, 8) })
GltfContainer.create(boss, { src: 'assets/boss.glb' })

// per-frame system
engine.addSystem((dt: number) => {
  const t = Transform.getMutable(boss)
  t.rotation = Quaternion.multiply(t.rotation, Quaternion.fromAngleAxis(dt * 30, Vector3.Up()))
})
```
- Tween: `Tween.setScale(e, from, to, ms, EasingFunction.EF_EASEINBOUNCE)` (seen in SDK101). `Tween.setMove(e, from, to, ms)` and `Tween.setRotate(e, qFrom, qTo, ms)` verified (explorer v0.199, 2026-11-24). Loop: `TweenSequence.create(e, { sequence: [], loop: TweenLoop.TL_YOYO })` verified. Avatar rides moving and tilting platforms.
- AudioSource: create works (verified); retrigger via `getMutable().playing=false/true` is deduped by CRDT, so use `AudioSource.playSound(entity, url)` for SFX. Animator **[unverified]**: see `.../3d-content-essentials/3d-model-animations.md`, `.../3d-content-essentials/sounds.md`.

## Input
- Click on entity (needs collider):
```ts
import { pointerEventsSystem, InputAction } from '@dcl/sdk/ecs'
pointerEventsSystem.onPointerDown({ entity: boss, opts: { button: InputAction.IA_POINTER, hoverText: 'Hit' } }, () => { /* damage */ })
```
- Global polling in a system:
```ts
import { inputSystem, PointerEventType } from '@dcl/sdk/ecs'
if (inputSystem.isTriggered(InputAction.IA_PRIMARY, PointerEventType.PET_DOWN)) { /* E key */ }
```
  `IA_PRIMARY` = E verified (`inputSystem.isPressed(InputAction.IA_PRIMARY)` hold detection works). `IA_SECONDARY` = F, `IA_ACTION_3..6` = 1–4 **[key mapping unverified]**. Left-click also rotates camera, so E is better for aim-from-cursor.
- Cursor ray: `PrimaryPointerInfo.getOrCreateMutable(engine.RootEntity).worldRayDirection`.

## Raycasts (projectiles / hitscan / boss line-of-sight)
```ts
import { raycastSystem, RaycastQueryType, ColliderLayer } from '@dcl/sdk/ecs'
raycastSystem.registerGlobalDirectionRaycast(
  { entity: src, opts: { direction: Vector3.Forward(), maxDistance: 30, queryType: RaycastQueryType.RQT_HIT_FIRST, collisionMask: ColliderLayer.CL_PHYSICS | ColliderLayer.CL_PLAYER } },
  (res) => res.hits.forEach(h => { /* h.entityId, h.position */ })
)
```
- Variants: `registerLocalDirectionRaycast`, `registerGlobalTargetRaycast` (`target`), `registerTargetEntityRaycast` (`targetEntity`). Result arrives ≥1 tick later.
- Only hits colliders. Default mask doesn't hit avatars: use `CL_PLAYER` / `CL_MAIN_PLAYER`. Always set mask explicitly.
- Avoid `continuous: true`; run on an interval. Cancel: `raycastSystem.removeRaycasterEntity(e)`.

## Trigger areas (boss AoE, hazard zones, arena entry)
```ts
import { TriggerArea, triggerAreaEventsSystem, ColliderLayer } from '@dcl/sdk/ecs'
TriggerArea.setBox(zone, ColliderLayer.CL_MAIN_PLAYER) // size = Transform.scale; also setSphere
triggerAreaEventsSystem.onTriggerEnter(zone, (r) => { /* r.trigger?.entity is who entered; r.triggeredEntity is the zone */ })
// onTriggerExit, onTriggerStay (every frame)
```
- Debug with `MeshRenderer.setBox(zone)`. Local player = `engine.PlayerEntity`. Player position: `Transform.get(engine.PlayerEntity).position`.

## Player
Teleport verified: `movePlayerTo({ newRelativePosition })` from `~system/RestrictedActions` (instant). Player position: `Transform.getOrNull(engine.PlayerEntity).position` verified (floor y 0.08). Avatar anims, locomotion (speed/jump limits) **[unverified API]**: `.../interactivity/avatars/move-player.md`, `avatar-animations.md`, `locomotion.md`.

## UI (React-ECS)
- Put UI in `ui.tsx` (JSX only in `.tsx`).
```tsx
import ReactEcs, { ReactEcsRenderer, UiEntity, Label } from '@dcl/sdk/react-ecs'
import { Color4 } from '@dcl/sdk/math'
const Hud = () => (
  <UiEntity uiTransform={{ width: '100%', height: '100%', positionType: 'absolute', justifyContent: 'flex-start', alignItems: 'center' }}>
    <UiEntity uiTransform={{ width: 600, height: 30, margin: { top: 40 } }} uiBackground={{ color: Color4.Red() }}>
      <Label value={`BOSS ${bossHp}`} fontSize={18} textAlign="middle-center" />
    </UiEntity>
  </UiEntity>
)
ReactEcsRenderer.setUiRenderer(Hud, { virtualWidth: 1920, virtualHeight: 1080 })
```
- One `setUiRenderer` per scene (extra: `addUiRenderer(owner, fn, opts)`). Single root `UiEntity`.
- Don't put mouse handlers on a full-screen wrapper (blocks all clicks). Avoid top-left (minimap/chat/mobile joystick). UI only visible inside scene bounds.
- `Button` component **[unverified]**: `.../2d-ui/ui_button_events.md`.

## Multiplayer (optional, not required)
- Serverless P2P: `syncEntity(entity, [Comp.componentId], id)` from `@dcl/sdk/network`; every client calls it.
- Authoritative "Multiplayer Server" (beta): `npm install --save-exact @dcl/sdk@auth-server @dcl/js-runtime@auth-server`, scene.json `"authoritativeMultiplayer": true`, branch with `isServer()`. Messages: `registerMessages(Schemas.Map({...}))` → `room.send/onMessage`. Server `Storage.set/get` (check `set` returns true) for leaderboards. Cold start ~15 s. Leaderboard example: https://github.com/decentraland/sdk7-test-scenes/tree/main/scenes/90%2C-9-authoritative-server-leaderboard
- Jam scope tip: skip multiplayer unless core loop is done by Day 4.

## Limits & assets
- Per parcel n: triangles n×10,000; entities n×200; bodies n×300; materials log2(n+1)×20; textures log2(n+1)×10; 200 files/parcel; 50 MB max per file; height 330 m (sync issues >200 m); nothing below y=0.
- File-size/count limits block deploy; others are soft (warnings, perf loss).
- Worlds: up to 300×300 parcels; storage 100 MB per NAME (+100 MB per LAND, +100 MB per 2,000 MANA held). ENS-domain World fixed 36 MB.
- glTF 2.0 only (.glb for upload), animations embedded, 1 UV map, textures power-of-two ≤1024. Avoid Draco (mobile). FBX → Blender → glTF.

## Deploy
- `npm run deploy -- --target-content https://worlds-content-server.decentraland.org` (required with `worldConfiguration`; else `DEPLOY_MISSING_TARGET_CONTENT`). Opens browser, sign with wallet (free).
- `--multi-scene` only for multi-scene worlds; without it, deploy overwrites the World's scene.
- CI: `DCL_PRIVATE_KEY` of a disposable operator wallet, never the owner key.
- Propagation takes minutes; final deploy well before the deadline.
