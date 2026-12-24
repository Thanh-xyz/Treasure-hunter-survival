# Treasure Hunter Survival 4.3.6 - Static analysis

## Scope and limits

This analysis is based on the decoded Android/Unity client. It does not contain the original C#
source project. Game C# was compiled through IL2CPP into ARM64 native code. Server-side logic is
not present in the XAPK. No live servers were contacted and no network probing was performed.

## Inventory

- Unity version: 6000.6.2f1
- Total Unity objects indexed: 263,178
- MonoBehaviour instances indexed: 50,985
- Unique Assembly-CSharp scripts: 828
- TextAssets exported: 27
- JSON configurations identified: 24
- Scene GameObjects indexed: 30,231
- Metadata magic: 0xfab11baf
- Metadata version field: 108
- Metadata identifiers: 128,871
- Game/network-related identifiers: 12,790
- RPC/network-style identifiers: 1,066

## Confirmed architecture

- `Assembly-CSharp` contains game-specific types and mechanics.
- Mirror, KCP, Telepathy and SimpleWebTransport provide client/server networking.
- ACTk and obscured value types provide client-side anti-cheat/tamper resistance.
- Pairip protects Android startup, licensing and native loading.
- Addressables and large JSON TextAssets provide content and balance data.
- Important authoritative decisions may execute only on the remote game server.

## High-value outputs

- `tables/assembly_csharp_scripts.csv`: game script class catalog and categories.
- `tables/*_script_usage.csv`: component counts and example GameObjects.
- `tables/*_monobehaviour_instances.csv`: script-to-object attachment map.
- `tables/*_scene_gameobjects.csv`: scene hierarchy and component lists.
- `configs/`: extracted gameplay and service configuration JSON.
- `tables/*_config_fields.csv`: top-level field types, ranges and sample values.
- `tables/network_regions.csv`: network regions from the embedded RemoteConfig.
- `native/network_rpc_identifiers.txt`: likely Mirror/server/client method identifiers.
- `native/game_logic_identifiers.txt`: identifiers relevant to game mechanics.
- `native/readelf_*.txt`: native ELF structure and exported IL2CPP API symbols.

## Interpretation warning

Names such as `Server...` found in the client do not prove that authoritative server
implementation is included. Mirror client builds can retain RPC stubs, serializers, data models
and prediction code while the decisive implementation remains on the server.
