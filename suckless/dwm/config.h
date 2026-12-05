/* See LICENSE file for copyright and license details. */
/* personal config, keybinds mirror the old mango setup */

/* appearance */
static const unsigned int borderpx  = 0;        /* border pixel of windows */
static const unsigned int snap      = 32;       /* snap pixel */
static const unsigned int systraypinning = 0;   /* 0: sloppy systray follows selected monitor, >0: pin systray to monitor X */
static const unsigned int systrayonleft = 1;    /* 0: systray in the right corner, >0: systray on left of status text */
static const unsigned int systrayspacing = 8;   /* systray spacing */
static const int systraypinningfailfirst = 1;   /* 1: if pinning fails, display systray on the first monitor, False: display systray on the last monitor*/
static const int showsystray        = 1;        /* 0 means no systray */
static const int showbar            = 1;        /* 0 means no bar */
static const int topbar             = 1;        /* 0 means bottom bar */
static const int barheight          = 30;       /* minimum bar height in px */
static const int sloppyfocus        = 0;        /* 1: focus follows mouse, 0: click to focus */
static const int statuspad          = 8;        /* px on each side of a status module */
static const int sepwidth           = 2;        /* px width of the line between status modules */
static const char *fonts[]          = { "JetBrainsMono Nerd Font:pixelsize=20" };

static const char col_bg[]     = "#1F2024";
static const char col_fg[]     = "#bcbdc8";
static const char col_accent[] = "#484C58"; /* same as rofi's selection */
static const char col_border[] = "#1c1c24";
static const char col_sep[]    = "#78797d";
static const char *colors[][3]      = {
	/*               fg      bg          border   */
	[SchemeNorm] = { col_fg, col_bg,     col_border },
	[SchemeSel]  = { col_fg, col_accent, col_accent },
	[SchemeSep]  = { col_sep, col_bg,    col_bg },
};

/* tagging */
static const char *tags[] = { "1", "2", "3", "4", "5", "6", "7", "8", "9" };

static const Rule rules[] = {
	/* xprop(1):
	 *	WM_CLASS(STRING) = instance, class
	 *	WM_NAME(STRING) = title
	 * floating windows always open centered.
	 * w/h: <= 1 is a fraction of the monitor, > 1 is pixels, 0 keeps the window's own size
	 */
	/* class         instance  title  tags mask  isfloating  monitor  w     h   */
	{ "yazi",        NULL,     NULL,  0,         1,          -1,      1200, 800 },
	{ "wiremix",     NULL,     NULL,  0,         1,          -1,      0.4,  0.5 },
	{ "mpv",         NULL,     NULL,  0,         1,          -1,      0,    0   },
	{ "qBittorrent", NULL,     NULL,  0,         1,          -1,      800,  450 },
	{ "Blueman-manager", NULL, NULL,  0,         1,          -1,      0,    0   },
};

/* layout(s) */
static const float mfact     = 0.5;  /* factor of master area size [0.05..0.95] */
static const int nmaster     = 1;    /* number of clients in master area */
static const int resizehints = 0;    /* 1 means respect size hints in tiled resizals */
static const int lockfullscreen = 1; /* 1 will force focus on the fullscreen window */
static const int refreshrate = 120;  /* refresh rate (per second) for client move/resize */

static const Layout layouts[] = {
	/* symbol     arrange function */
	{ "[]=",      tile },    /* first entry is default */
	{ "><>",      NULL },    /* no layout function means floating behavior */
};

/* key definitions */
#define MODKEY Mod4Mask
#define ALT    Mod1Mask
#define CTRL   ControlMask
#define SHIFT  ShiftMask

static void
tagandview(const Arg *arg)
{
	tag(arg);
	view(arg);
}

#define TAGKEYS(KEY,TAG) \
	{ MODKEY,                       KEY,      view,           {.ui = 1 << TAG} }, \
	{ MODKEY|SHIFT,                 KEY,      tag,            {.ui = 1 << TAG} }, \
	{ MODKEY|CTRL,                  KEY,      tagandview,     {.ui = 1 << TAG} },

/* helper for spawning shell commands in the pre dwm-5.0 fashion */
#define SHCMD(cmd) { .v = (const char*[]){ "/bin/sh", "-c", cmd, NULL } }
#define SCRIPT(name) "$HOME/.local/bin/scripts/" name

/* commands */
/* kitty -1: windows open from one running kitty (~/.xinitrc starts it hidden), ~60ms instead of ~700ms */
static const char *termcmd[]  = { "kitty", "-1", NULL };
static const char *menucmd[]  = { "rofi", "-show", "drun", NULL };
static const char *yazicmd[]  = { "kitty", "-1", "--class", "yazi", "-e", "yazi", NULL };
static const char *mixercmd[] = { "kitty", "-1", "--class", "wiremix", "-e", "wiremix", NULL };
static const char *pickcmd[]  = { "xcolor", "-s", "clipboard", NULL };
static const char *clipcmd[]  = { "sh", "-c", "CM_LAUNCHER=rofi clipmenu -p clipboard", NULL };

/* volume changes also poke the status bar so it updates instantly */
#define BARUPDATE "; pkill -USR1 -x dwm-status.sh"
#define VOLUP   SHCMD("wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+" BARUPDATE)
#define VOLDOWN SHCMD("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-" BARUPDATE)
#define VOLMUTE SHCMD("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle" BARUPDATE)
#define BRIUP   SHCMD(SCRIPT("brightness.sh") " up")
#define BRIDOWN SHCMD(SCRIPT("brightness.sh") " down")

#include <X11/XF86keysym.h>

static const Key keys[] = {
	/* modifier                     key        function        argument */
	/* apps */
	{ MODKEY,                       XK_Return, spawn,          {.v = termcmd } },
	{ MODKEY,                       XK_a,      spawn,          {.v = menucmd } },
	{ MODKEY,                       XK_e,      spawn,          {.v = yazicmd } },
	{ MODKEY,                       XK_v,      spawn,          {.v = mixercmd } },
	{ MODKEY,                       XK_u,      spawn,          {.v = pickcmd } },
	{ MODKEY,                       XK_c,      spawn,          {.v = clipcmd } },
	{ MODKEY|SHIFT,                 XK_s,      spawn,          SHCMD(SCRIPT("screenshot.sh")) },
	{ MODKEY,                       XK_w,      spawn,          SHCMD(SCRIPT("wallpaper-picker.sh")) },
	{ CTRL,                         XK_Escape, spawn,          SHCMD(SCRIPT("monitor-toggle.sh")) },

	/* volume */
	{ 0,              XF86XK_AudioRaiseVolume, spawn,          VOLUP },
	{ 0,              XF86XK_AudioLowerVolume, spawn,          VOLDOWN },
	{ 0,              XF86XK_AudioMute,        spawn,          VOLMUTE },
	{ MODKEY,                       XK_equal,  spawn,          VOLUP },
	{ MODKEY,                       XK_minus,  spawn,          VOLDOWN },
	{ MODKEY,                       XK_Right,  spawn,          VOLUP },
	{ MODKEY,                       XK_Left,   spawn,          VOLDOWN },

	/* brightness */
	{ 0,             XF86XK_MonBrightnessUp,   spawn,          BRIUP },
	{ 0,             XF86XK_MonBrightnessDown, spawn,          BRIDOWN },
	{ MODKEY,                       XK_Up,     spawn,          BRIUP },
	{ MODKEY,                       XK_Down,   spawn,          BRIDOWN },

	/* session */
	{ MODKEY,                       XK_q,      killclient,     {0} },
	{ MODKEY|SHIFT,                 XK_q,      quit,           {0} },
	{ MODKEY|SHIFT,                 XK_r,      restart,        {0} },
	{ CTRL|ALT,                     XK_Escape, quit,           {0} },
	{ MODKEY,                       XK_b,      togglebar,      {0} },

	/* focus */
	{ MODKEY,                       XK_j,      focusstack,     {.i = +1 } },
	{ MODKEY,                       XK_k,      focusstack,     {.i = -1 } },
	{ MODKEY,                       XK_Tab,    focusstack,     {.i = +1 } },
	{ ALT,                          XK_Left,   focusdir,       {.i = 0 } },
	{ ALT,                          XK_Right,  focusdir,       {.i = 1 } },
	{ ALT,                          XK_Up,     focusdir,       {.i = 2 } },
	{ ALT,                          XK_Down,   focusdir,       {.i = 3 } },
	{ ALT,                          XK_Tab,    focuslast,      {0} },

	/* swap / zoom / move */
	{ MODKEY|SHIFT,                 XK_j,      movestack,      {.i = +1 } },
	{ MODKEY|SHIFT,                 XK_k,      movestack,      {.i = -1 } },
	{ MODKEY,                       XK_space,  zoom,           {0} },
	{ MODKEY|SHIFT,                 XK_Left,   movedir,        {.i = 0 } },
	{ MODKEY|SHIFT,                 XK_Right,  movedir,        {.i = 1 } },
	{ MODKEY|SHIFT,                 XK_Up,     movedir,        {.i = 2 } },
	{ MODKEY|SHIFT,                 XK_Down,   movedir,        {.i = 3 } },

	/* master-stack sizing */
	{ MODKEY,                       XK_h,      setmfact,       {.f = -0.05} },
	{ MODKEY,                       XK_l,      setmfact,       {.f = +0.05} },
	{ MODKEY,                       XK_i,      incnmaster,     {.i = +1 } },
	{ MODKEY,                       XK_d,      incnmaster,     {.i = -1 } },

	/* window state / layout */
	{ MODKEY,                       XK_f,      togglefloating, {0} },
	{ ALT,                          XK_f,      togglefullscreen, {0} },
	{ MODKEY,                       XK_t,      setlayout,      {.v = &layouts[0]} },
	{ MODKEY|SHIFT,                 XK_f,      setlayout,      {.v = &layouts[1]} },
	{ MODKEY|SHIFT,                 XK_space,  setlayout,      {0} },

	/* keyboard move / resize (makes the window floating) */
	{ CTRL|SHIFT,                   XK_Up,     moveresizekb,   {.v = (int []){   0, -50,   0,   0 } } },
	{ CTRL|SHIFT,                   XK_Down,   moveresizekb,   {.v = (int []){   0,  50,   0,   0 } } },
	{ CTRL|SHIFT,                   XK_Left,   moveresizekb,   {.v = (int []){ -50,   0,   0,   0 } } },
	{ CTRL|SHIFT,                   XK_Right,  moveresizekb,   {.v = (int []){  50,   0,   0,   0 } } },
	{ CTRL|ALT,                     XK_Up,     moveresizekb,   {.v = (int []){   0,   0,   0, -50 } } },
	{ CTRL|ALT,                     XK_Down,   moveresizekb,   {.v = (int []){   0,   0,   0,  50 } } },
	{ CTRL|ALT,                     XK_Left,   moveresizekb,   {.v = (int []){   0,   0, -50,   0 } } },
	{ CTRL|ALT,                     XK_Right,  moveresizekb,   {.v = (int []){   0,   0,  50,   0 } } },

	/* tags */
	{ CTRL,                         XK_Left,   viewadjacent,   {.i = -1 } },
	{ CTRL,                         XK_Right,  viewadjacent,   {.i = +1 } },
	{ CTRL|MODKEY,                  XK_Left,   tagadjacent,    {.i = -1 } },
	{ CTRL|MODKEY,                  XK_Right,  tagadjacent,    {.i = +1 } },
	{ MODKEY,                       XK_0,      view,           {.ui = ~0 } },
	TAGKEYS(                        XK_1,                      0)
	TAGKEYS(                        XK_2,                      1)
	TAGKEYS(                        XK_3,                      2)
	TAGKEYS(                        XK_4,                      3)
	TAGKEYS(                        XK_5,                      4)
	TAGKEYS(                        XK_6,                      5)
	TAGKEYS(                        XK_7,                      6)
	TAGKEYS(                        XK_8,                      7)
	TAGKEYS(                        XK_9,                      8)

	/* monitors */
	{ ALT|SHIFT,                    XK_Left,   focusmon,       {.i = -1 } },
	{ ALT|SHIFT,                    XK_Right,  focusmon,       {.i = +1 } },
	{ MODKEY|ALT,                   XK_Left,   tagmon,         {.i = -1 } },
	{ MODKEY|ALT,                   XK_Right,  tagmon,         {.i = +1 } },
};

/* button definitions */
/* click can be ClkTagBar, ClkLtSymbol, ClkStatusText, ClkWinTitle, ClkClientWin, or ClkRootWin */
static const Button buttons[] = {
	/* click                event mask      button          function        argument */
	{ ClkLtSymbol,          0,              Button1,        setlayout,      {.v = &layouts[0]} },
	{ ClkLtSymbol,          0,              Button3,        setlayout,      {.v = &layouts[1]} },
	{ ClkStatusText,        0,              Button2,        spawn,          {.v = termcmd } },
	{ ClkClientWin,         MODKEY,         Button1,        movemouse,      {0} },
	{ ClkClientWin,         MODKEY,         Button2,        togglefloating, {0} },
	{ ClkClientWin,         MODKEY,         Button3,        resizemouse,    {0} },
	{ ClkClientWin,         MODKEY,         Button4,        viewadjacent,   {.i = -1 } },
	{ ClkClientWin,         MODKEY,         Button5,        viewadjacent,   {.i = +1 } },
	{ ClkRootWin,           MODKEY,         Button4,        viewadjacent,   {.i = -1 } },
	{ ClkRootWin,           MODKEY,         Button5,        viewadjacent,   {.i = +1 } },
	{ ClkTagBar,            0,              Button1,        view,           {0} },
	{ ClkTagBar,            0,              Button3,        toggleview,     {0} },
	{ ClkTagBar,            MODKEY,         Button1,        tag,            {0} },
	{ ClkTagBar,            MODKEY,         Button3,        toggletag,      {0} },
};
