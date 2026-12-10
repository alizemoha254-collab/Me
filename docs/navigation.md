# Screens and navigation (Expo Router)

Each file in `app/` becomes a screen; the folder tree is the navigation.

```
app/
  _layout.tsx            root Stack + auth check
  (tabs)/
    _layout.tsx          Tabs: Home, Search, Profile
    index.tsx            Home tab        "/"
    search.tsx           Search tab      "/search"
    profile.tsx          Profile tab     "/profile"
  item/[id].tsx          detail screen   "/item/42"
  (auth)/
    login.tsx
    signup.tsx
```

- `_layout.tsx` decides how screens in a folder are shown: `Stack` (slide over, back button) or `Tabs` (bottom bar).
- Folders in parentheses are groups: they organise files without changing the URL.
- `[id].tsx` is a dynamic screen; read the value with `useLocalSearchParams()`.

## Tabs layout

```tsx
import { Tabs } from "expo-router";

export default function TabLayout() {
  return (
    <Tabs>
      <Tabs.Screen name="index" options={{ title: "Home" }} />
      <Tabs.Screen name="search" options={{ title: "Search" }} />
      <Tabs.Screen name="profile" options={{ title: "Profile" }} />
    </Tabs>
  );
}
```

## Moving between screens

```tsx
import { Link, useRouter } from "expo-router";

<Link href="/settings">Open settings</Link>   // like <a href>

const router = useRouter();
router.push("/item/42");   // forward
router.back();             // back
router.replace("/login");  // swap, no going back
```

## Auth gate

Check the Supabase session once in the root layout: signed out → `(auth)/login`, signed in → `(tabs)`. Every screen below is then protected.

## Why it helps at launch

- Deep links work for free (notifications can open `/item/42`).
- The folder tree is the app map, so bugs are easy to locate.
- The same routes can run on the web later.
