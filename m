Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798616002;
	b=5bFbkNQNxgnsOG0YBWTX2aXlG4i8NyTzi5pJjIxmXJF8WFfYJH9Oqqpr0qcUiNv43PoD
	 GPCGUBNqJTDPzj4TyKYrh1v/pwoKPWkSE/aq9W0bIbe/8sXJf40rBOMh8k8UfWskO9R+Z
	 vsd0CXfu61dU2+7a00xY2q8iXS+X81fZnrGz+AvQfUbx61rsG+Kg8x5csFiUseIlTuSQI
	 VpGGa2FT8gEZapgFf4TtArE+DFlF/d1esdXc1pfdlONXT64FKAWq1IxjlaoNVCfvhUUYO
	 P2l23kLAy78TGw4fOhLyodkQsu5kkavCs2oKgDSZwxw5EVdfQCfeArMK1dzibq6ECBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2lMTgycXK2N7ExX1N+axlUp8AiO1Qu7PD44GWNXwD9s=;
	b=gyEvdWD2m23G6KydFFcNtiUO+ULjboSqlZ+zV3h0ar9E0lM68UapJMB9LoLZRgJvopig
	 pNxx1ZAAlmeLYmn8yf8JIhbok1+Wi/CZSZYWaND25mXXqJ28SrOhiBZQvGiXT6m6sqhUB
	 /HUOIAa26kxCTQbFfPji8KZuuvVkiSr4jl32vOmBkt+r+fzAwGgtWZHA706p+MqqbsaYh
	 2LGeVQmcB0kSjy6jp9AlYW5ejtcFgSKnj2HC/vDz/1LHIUijjL6Df+Ln8d5yR2COLFZlF
	 sxPSIdUpKA7IGiJnDNoxVQ2QYdOu5Mu+ZLr4s9Hu6YSdIuKbnX5Yt8GdGkZXJ52hhkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBgjGUXx;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A9E606A335
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 07:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A9E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBgjGUXx
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f2ca837d99so1760765b3a.3
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 23:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798616001; x=1799220801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2lMTgycXK2N7ExX1N+axlUp8AiO1Qu7PD44GWNXwD9s=;
        b=kBgjGUXxJGISibIixVdcbBDuCzhu4qWMaalIMcD5uhxn3020TRtwqKAKSNbwmPyg9P
         01pWB2ArUVcc6EDeNCCR0ymkwHID81Jbka+omdS5SSJWRiDYFF+u1N84OEWy196y51+H
         1Sx7xExKcPYmTe101H5ikU9OmNde9TrT5PDw0b000+Thw0WjnOkdU2If1kQmnm3ag3kt
         ocNdx/er+Pgjbt4vnYa3rOrM3/pNSKy3q3okIXyxDMtjrbYKki0N/9hzVoEWv5l0sEw7
         lAsgkxp1xNcGpdx2BcSCsKGqcysAlY0Y0yRZ3CLzWFFyHOOTqdGuyCICIepcWjV/st9X
         xjlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798616001; x=1799220801;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2lMTgycXK2N7ExX1N+axlUp8AiO1Qu7PD44GWNXwD9s=;
        b=BNsnlZYcLyDR1ph+RvLwfJP5iM1LpTlmX6/nargksq5NAdxBgavmsPmttjw6SQv5kI
         iT4U35Lc2ePTTrnUQoMJMzv6QxwEw2ysoplKE6x6DIlN5Jz7kosnp5TbOdKCmS0g+Byo
         aXfggmFaRlVzt5UPJoEoxSWV1d1WhRonGOGRdLGcbnA929U46GRabbXofrok5pjAQIiB
         0PWgEw1hcRBKa5t8SyBUHnLkdOAExyvjupf+x4XkyNsk/eeNthnFgga+RJKRktrSBbUB
         +w9atv/4PkpM06uvpYFkB2Drm/gpCN5MeKtkXfR0kNppFvvWpIuMnm+5/ZFTBS30nHaW
         q/OA==
X-Forwarded-Encrypted: i=1; AL+hErH3fkhJkRyy1QhCf2wUy1iWp9vKHGpiIh4gql6jGjGxd3ZeL/RULXTBo9aO+2Pdfz7Meoq9XXGMcqN4QPxuON0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrvokeK+jFIh3hojyq4ActlS4m3aTGa1gy4rN7tbBub2dV8ymn
	dxRqxU/GX+CXMIdF7cRdGCFZg/RVTHEmCemb7xs9ea2iYS2ubqCOSbhs
X-Gm-Gg: AZFdTZcY3+j/q7MognjdSbxdPOTQdkrtB59SBb+UkFDQjGSKCmr6kv9gQKP+VtGVhAl
	LX6SVkbuCFWRUQjdeAFcNtR6WONK/UT2C/O73jclBarxFeCsgSSuJxgf/AETUbh2XjcEj1W5rl5
	3aWrOtO0vW7ZwLGUxJuYWXT7eBTT3NvgOPb4AclfQaANheg57llYJhQCiHnrF7b3PN/dwkVUuv1
	WLJi3YBrlZ+ODXTOo1T7cE7hmgUPs5XhDIJcPCqWjGyZ2T05GB4LIv6RImGYcBKMWPAW+9suy0n
	o6wG/vZE3LL+DU61FeEp7V16LHhNsM1Yk+LqcLrt4AfnXc4turoaqYrRLhV/vEcmqfI+7E4OKQC
	nOST59HjRbZTAgLC4WaWx9kdEtbr4eL/i9GQHPy2xq33vb9TlV5pPTorYYAOSOqf41KKCuCYt+f
	yOQ4woRsaRPzF0UUOWFtC3rd5Cj6swC5TDi/H6eqdnuki4f7wvr5DKoyPY5iGMJD71VmzmlwUS7
	eNXkHLVvgEv9qpOedzY9ULVQzVN9QuC41WEVF6rmZrJxwh8q0Oe2Kf5LyKSJxSkyoNc2TIDStJD
	WfKPh9m/AvRY5NZRYamOPjwVY0vHMyc2rb/vblgSEvNQauN6YNe4rg1tazBQfheLz6FsP+czFoZ
	jezj4Pc9sVDd8k0e/3fOo8uI=
X-Received: by 2002:a17:90b:4c90:b0:3b9:c2b0:864f with SMTP id 98e67ed59e1d1-3bbbb7c8b8amr22651306a91.51.1798616000751;
        Tue, 29 Dec 2026 23:33:20 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:3705::57b:1d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm51345725a91.14.2026.12.29.23.33.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 23:33:20 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	netdev@vger.kernel.org
Cc: Xuanqiang Luo <xuanqiang.luo@linux.dev>,
	Victor Nogueira <victor@mojatatu.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH net v4 3/3] selftests: net: add CBS link change notifier test
Date: Wed, 30 Dec 2026 15:32:39 +0800
Message-ID: <f9e111d445ebed2cd0280df9ca393e1e9c9795b4.1798609869.git.zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1798609869.git.zhiqizhangg@gmail.com>
References: <cover.1798609869.git.zhiqizhangg@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add a Python regression test under tools/testing/selftests/net/ using
the shared lib/py helpers. It creates two software CBS qdiscs below a
prio root on a TAP device, changes the advertised link speed from
10 Mbit/s to 100 Mbit/s, and measures shaped throughput after
NETDEV_UP and NETDEV_CHANGE.

Create an unrelated 5 Mbit/s CBS control instance on a second TAP
device between the two target instances. Because cbs_init() inserts at
the head of cbs_list, the traversal order is band2 -> control -> band1,
so the test checks that unrelated devices are skipped both before and
after a match.

Record the measurement start timestamp immediately before sending the
frames so reader scheduling delays cannot compress the window and
inflate the reported rate. Compare the notified rates against the
rates after an identical tc qdisc change, bound both against the
50 Mbit/s idleslope with room for scheduling jitter (and relax bounds
with KSFT_MACHINE_SLOW=yes), and check that the control instance stays
near 5 Mbit/s.

Register cbs_notifier.py in TEST_PROGS and enable CONFIG_NET_SCH_CBS=m
in tools/testing/selftests/net/config. Skip when privileges, tools,
high-resolution timers, network namespaces, /dev/net/tun, AF_PACKET,
or the prio/cbs qdiscs are unavailable; report runtime errors and
timeouts as failures.

This covers the bug fixed by the previous patch, where only the newest
CBS instance attached to a device was refreshed on link changes.

Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 tools/testing/selftests/net/Makefile        |   1 +
 tools/testing/selftests/net/cbs_notifier.py | 306 ++++++++++++++++++++
 tools/testing/selftests/net/config          |   1 +
 3 files changed, 308 insertions(+)
 create mode 100755 tools/testing/selftests/net/cbs_notifier.py

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 3c32ab1a79..c1a3844e7b 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -21,6 +21,7 @@ TEST_PROGS := \
 	broadcast_ether_dst.sh \
 	broadcast_pmtu.sh \
 	busy_poll_test.sh \
+	cbs_notifier.py \
 	cmsg_ip.sh \
 	cmsg_so_mark.sh \
 	cmsg_so_priority.sh \
diff --git a/tools/testing/selftests/net/cbs_notifier.py b/tools/testing/selftests/net/cbs_notifier.py
new file mode 100755
index 0000000000..49ce2f398f
--- /dev/null
+++ b/tools/testing/selftests/net/cbs_notifier.py
@@ -0,0 +1,306 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: GPL-2.0
+"""Regression test for CBS netdevice link-change notifications."""
+
+from collections import namedtuple
+import contextlib
+import errno
+import fcntl
+import os
+import queue
+import select
+import shutil
+import socket
+import struct
+import threading
+import time
+
+from lib.py import CmdExitFailure, KsftNamedVariant, KsftSkipEx, NetNS
+from lib.py import NetNSEnter, RtnlFamily, ethtool, ip, ksft_exit, ksft_gt
+from lib.py import ksft_lt, ksft_pr, ksft_run, ksft_variants, tc
+
+DEV, CONTROL_DEV, ETH_P_EXP1 = "cbstest0", "cbscontrol0", 0x88B5
+ETH_HDR = b"\x02\x00\x00\x00\x00\x02\x02\x00\x00\x00\x00\x01\x88\xb5"
+IFF_TAP, IFF_NO_PI, FRAME_SIZE, FRAME_COUNT, CONTROL_COUNT = (
+    0x0002, 0x1000, 1500, 400, 100)
+MEASURE_TIMEOUT_S = 10.0
+_SKIP_QDISC = ("Specified qdisc kind is unknown", "Unknown qdisc",
+               "No such file or directory", "Operation not supported")
+_SKIP_NETNS = ("Operation not permitted", "Permission denied",
+               "Invalid argument", "not supported")
+TapDev = namedtuple("TapDev", "name fd")
+
+
+def _tunsetiff() -> int:
+    """Return TUNSETIFF (_IOW('T', 202, int)) for the host architecture."""
+    mach = os.uname().machine
+    ioc_w = (4 << 29 if mach.startswith(
+        ("alpha", "mips", "ppc", "powerpc", "sparc"))
+             else 2 << 30 if mach.startswith("parisc") else 1 << 30)
+    return ioc_w | (4 << 16) | (ord("T") << 8) | 202
+
+
+def _check_prereqs() -> None:
+    """Skip when privileges, tools, or high-res timers are absent."""
+    if os.geteuid() != 0:
+        raise KsftSkipEx("needs root privileges")
+    for prog in ("ip", "tc", "ethtool"):
+        if not shutil.which(prog):
+            raise KsftSkipEx(f"missing command: {prog}")
+    if time.clock_getres(time.CLOCK_MONOTONIC) > 1e-4:
+        raise KsftSkipEx("high-resolution timers unavailable")
+
+
+def _create_netns() -> NetNS:
+    """Create a network namespace, skipping if unsupported."""
+    try:
+        return NetNS()
+    except CmdExitFailure as exc:
+        if any(msg in exc.cmd.stderr for msg in _SKIP_NETNS):
+            raise KsftSkipEx("network namespaces unavailable") from exc
+        raise
+
+
+def _open_tap(ns: str, dev: str, stack: contextlib.ExitStack) -> TapDev:
+    """Create a TAP device in ns and disable IPv6 on it."""
+    with NetNSEnter(ns):
+        try:
+            fd = os.open("/dev/net/tun", os.O_RDWR | os.O_CLOEXEC)
+        except OSError as exc:
+            if exc.errno in (errno.ENOENT, errno.ENODEV,
+                             errno.ENXIO, errno.EPERM):
+                raise KsftSkipEx("needs /dev/net/tun") from exc
+            raise
+        stack.callback(os.close, fd)
+        req = bytearray(struct.pack("16sH22x", dev.encode(),
+                                    IFF_TAP | IFF_NO_PI))
+        try:
+            fcntl.ioctl(fd, _tunsetiff(), req)
+        except OSError as exc:
+            if exc.errno in (errno.EPERM, errno.ENODEV, errno.ENXIO):
+                raise KsftSkipEx("cannot create TAP device") from exc
+            raise
+        try:
+            with open(f"/proc/sys/net/ipv6/conf/{dev}/disable_ipv6", "w",
+                      encoding="utf-8") as sysctl:
+                sysctl.write("1\n")
+        except OSError:
+            pass
+    return TapDev(dev, fd)
+
+
+def _tc_add_qdisc(args: str, ns: str, kind: str) -> None:
+    """Add a qdisc, skipping only if the kernel lacks it."""
+    try:
+        tc(f"qdisc add {args}", ns=ns)
+    except CmdExitFailure as exc:
+        if any(msg in exc.cmd.stderr for msg in _SKIP_QDISC):
+            raise KsftSkipEx(f"needs {kind} qdisc support") from exc
+        raise
+
+
+def _setup_dev(ns: str, dev: str, bring_up: bool) -> None:
+    """Set queue length, initial 10 Mbit/s speed, and prio root."""
+    ip(f"link set dev {dev} txqueuelen 1000", ns=ns)
+    ethtool(f"-s {dev} speed 10 duplex full autoneg off", ns=ns)
+    if bring_up:
+        ip(f"link set dev {dev} up", ns=ns)
+    _tc_add_qdisc(f"dev {dev} root handle 1: prio bands 3", ns, "prio")
+
+
+def _cbs_qdisc(verb: str, band: int, ns: str) -> None:
+    """Add or refresh a 50 Mbit/s software CBS instance on DEV."""
+    args = (f"dev {DEV} parent 1:{band} handle {band}0: cbs idleslope 50000 "
+            "sendslope -50000 hicredit 750 locredit -750 offload 0")
+    if verb == "add":
+        _tc_add_qdisc(args, ns, "cbs")
+    else:
+        tc(f"qdisc {verb} {args}", ns=ns)
+
+
+def _open_link_monitor(ns: str, stack: contextlib.ExitStack) -> RtnlFamily:
+    """Subscribe to RTM_NEWLINK events in ns and drain stale items."""
+    with NetNSEnter(ns):
+        rtnl = RtnlFamily()
+    stack.callback(rtnl.close)
+    rtnl.ntf_subscribe("rtnlgrp-link")
+    rtnl.check_ntf()
+    while True:
+        with contextlib.suppress(queue.Empty):
+            rtnl.async_msg_queue.get_nowait()
+            continue
+        return rtnl
+
+
+def _set_carrier(ns: str, rtnl: RtnlFamily, carrier_on: bool) -> None:
+    """Toggle DEV carrier and wait for linkwatch's RTM_NEWLINK."""
+    ip(f"link set dev {DEV} carrier {'on' if carrier_on else 'off'}", ns=ns)
+    for msg in rtnl.poll_ntf(duration=5):
+        if msg["name"] != "getlink":
+            continue
+        link = msg["msg"]
+        if link.get("ifname") != DEV or link.get("carrier") != int(carrier_on):
+            continue
+        flags = link.get("ifi-flags", set())
+        if "up" not in flags:
+            raise AssertionError(f"{DEV} was administratively down")
+        if ("running" in flags) != carrier_on:
+            continue
+        ksft_pr(f"carrier={int(carrier_on)} RTM_NEWLINK flags={sorted(flags)}")
+        return
+    raise TimeoutError(f"timed out waiting for carrier={int(carrier_on)}")
+
+
+def _open_packet_sock(ns: str, tap: TapDev, band: int) -> socket.socket:
+    """Open and bind an AF_PACKET raw socket for one CBS band."""
+    with NetNSEnter(ns):
+        try:
+            tx = socket.socket(socket.AF_PACKET, socket.SOCK_RAW,
+                               socket.htons(ETH_P_EXP1))
+        except OSError as exc:
+            if exc.errno in (errno.EPERM, errno.EAFNOSUPPORT):
+                raise KsftSkipEx("needs AF_PACKET raw socket") from exc
+            raise
+        try:
+            tx.settimeout(MEASURE_TIMEOUT_S)
+            tx.bind((tap.name, 0))
+            tx.setsockopt(socket.SOL_SOCKET, socket.SO_PRIORITY, 0x10000 | band)
+        except OSError:
+            tx.close()
+            raise
+    return tx
+
+
+def _send_loop(tx: socket.socket, frame: bytes, count: int,
+               state: dict, stop: threading.Event) -> None:
+    """Record t0 just before sending count frames."""
+    state["t0"] = time.monotonic_ns()
+    for _ in range(count):
+        if stop.is_set():
+            return
+        try:
+            sent = tx.send(frame)
+        except OSError as exc:
+            state["err"].append(exc)
+            return
+        if sent != len(frame):
+            state["err"].append(OSError(errno.EIO, f"short send: {sent}"))
+            return
+
+
+def _raise_if_error(state: dict) -> None:
+    """Re-raise the first transmit error recorded by the sender thread."""
+    if state["err"]:
+        raise state["err"][0]
+
+
+def _measure(ns: str, tap: TapDev, band: int, phase: str,
+             count: int = FRAME_COUNT) -> float:
+    """Measure shaped throughput in Mbit/s for one CBS band."""
+    poller = select.poll()
+    poller.register(tap.fd, select.POLLIN)
+    while poller.poll(0):
+        os.read(tap.fd, 65536)
+    frame = ETH_HDR + bytes([band]) * (FRAME_SIZE - len(ETH_HDR))
+    state = {"t0": 0, "err": []}
+    stop = threading.Event()
+    with _open_packet_sock(ns, tap, band) as tx:
+        sender = threading.Thread(target=_send_loop, daemon=True,
+                                  args=(tx, frame, count, state, stop))
+        deadline, received, t1 = time.monotonic() + MEASURE_TIMEOUT_S, 0, 0
+        sender.start()
+        try:
+            while received < count:
+                _raise_if_error(state)
+                if time.monotonic() >= deadline:
+                    raise TimeoutError(
+                        f"TAP timeout after {received}/{count} frames")
+                if poller.poll(200) and os.read(tap.fd, 65536) == frame:
+                    t1 = time.monotonic_ns()
+                    received += 1
+        finally:
+            stop.set()
+            sender.join(timeout=2.0)
+        _raise_if_error(state)
+    mbps = (count - 1) * FRAME_SIZE * 8 * 1e3 / (t1 - state["t0"])
+    ksft_pr(f"phase={phase} dev={tap.name} band={band} frames={received} "
+            f"seconds={(t1 - state['t0']) / 1e9:.6f} mbps={mbps:.3f}")
+    return mbps
+
+
+def _measure_dev(ns: str, tap: TapDev, band: int, phase: str,
+                 slow: bool) -> float:
+    """Measure DEV throughput; retry once on slow-machine dips."""
+    rate = _measure(ns, tap, band, phase)
+    if slow and rate < 15.0:
+        ksft_pr(f"retrying slow sample: phase={phase} band={band}")
+        rate = max(rate, _measure(ns, tap, band, f"{phase}_retry"))
+    return rate
+
+
+def _check_rates(notified: list[float], refreshed: list[float],
+                 control: tuple[float, float], slow: bool) -> None:
+    """Validate absolute and relative target and control rates."""
+    min_rate, ratio, min_ctrl = (15.0, 0.5, 2.0) if slow else (20.0, 0.6, 3.0)
+    for band, (n_rate, r_rate) in enumerate(zip(notified, refreshed), 1):
+        ksft_gt(r_rate, min_rate, f"band {band} refreshed too slow")
+        ksft_lt(r_rate, 60.0, f"band {band} refreshed too fast")
+        ksft_gt(n_rate, min_rate, f"band {band} notified too slow")
+        ksft_lt(n_rate, 60.0, f"band {band} notified too fast")
+        ksft_gt(n_rate, r_rate * ratio, f"band {band} notified below ratio")
+        ksft_lt(n_rate, r_rate / ratio, f"band {band} notified above ratio")
+    for label, rate in zip(("before", "after"), control):
+        ksft_gt(rate, min_ctrl, f"unrelated {label} too slow")
+        ksft_lt(rate, 7.0, f"unrelated {label} too fast")
+
+
+@ksft_variants([
+    KsftNamedVariant("netdev_up", False),
+    KsftNamedVariant("netdev_change", True),
+])
+def test_cbs_notifier(change: bool) -> None:
+    """Verify NETDEV_UP or NETDEV_CHANGE updates all CBS instances."""
+    _check_prereqs()
+    slow = os.environ.get("KSFT_MACHINE_SLOW") == "yes"
+    event = "NETDEV_CHANGE" if change else "NETDEV_UP"
+    ksft_pr(f"event={event} slow={int(slow)}")
+    with _create_netns() as netns, contextlib.ExitStack() as stack:
+        ns = str(netns)
+        tap = _open_tap(ns, DEV, stack)
+        _setup_dev(ns, DEV, bring_up=change)
+        # Create control between band 1 and band 2 so head-inserted cbs_list
+        # is band2 -> control -> band1, exercising skips after a match.
+        _cbs_qdisc("add", 1, ns)
+        ctrl = _open_tap(ns, CONTROL_DEV, stack)
+        _setup_dev(ns, CONTROL_DEV, bring_up=True)
+        _tc_add_qdisc(f"dev {CONTROL_DEV} parent 1:1 handle 10: cbs "
+                      "idleslope 5000 sendslope -5000 "
+                      "hicredit 750 locredit -750 offload 0", ns, "cbs")
+        _cbs_qdisc("add", 2, ns)
+        ctrl_before = _measure(ns, ctrl, 1, "unrelated_before", CONTROL_COUNT)
+        rtnl = _open_link_monitor(ns, stack) if change else None
+        if change:
+            _set_carrier(ns, rtnl, False)
+        ethtool(f"-s {DEV} speed 100 duplex full autoneg off", ns=ns)
+        if change:
+            _set_carrier(ns, rtnl, True)
+        else:
+            ip(f"link set dev {DEV} up", ns=ns)
+        notified = [_measure_dev(ns, tap, b, f"after_{event}", slow)
+                    for b in (1, 2)]
+        ctrl_after = _measure(ns, ctrl, 1, "unrelated_after", CONTROL_COUNT)
+        for band in (1, 2):
+            _cbs_qdisc("change", band, ns)
+        refreshed = [_measure_dev(ns, tap, b, "after_tc_change", slow)
+                     for b in (1, 2)]
+    _check_rates(notified, refreshed, (ctrl_before, ctrl_after), slow)
+
+
+def main() -> None:
+    """Run CBS link-change notifier regression tests."""
+    ksft_run([test_cbs_notifier])
+    ksft_exit()
+
+
+if __name__ == "__main__":
+    main()
diff --git a/tools/testing/selftests/net/config b/tools/testing/selftests/net/config
index 18dfb45fb9..81b8313cb0 100644
--- a/tools/testing/selftests/net/config
+++ b/tools/testing/selftests/net/config
@@ -106,6 +106,7 @@ CONFIG_NET_L3_MASTER_DEV=y
 CONFIG_NET_NS=y
 CONFIG_NET_NSH=m
 CONFIG_NET_PKTGEN=m
+CONFIG_NET_SCH_CBS=m
 CONFIG_NET_SCH_ETF=m
 CONFIG_NET_SCH_FQ=m
 CONFIG_NET_SCH_FQ_CODEL=m
-- 
2.54.0 (Apple Git-157)

