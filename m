Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425839;
	b=koSn8kmXMeQ2v8ilVKHnRqD9ucZ6mlSWiXNQKajDWMqg+x6cXR2oxZVIhCTYoI/6ZqVt
	 zn6YVCJDnb5uwg9MM92p5XlviSD5f/mYxDqkkqUHprPuZS06rTRufVTWBSa8I2ro4Yh0+
	 G/R/y6wHE0yjbWrglTDYeLSCZjTSolOX4UHZteEX+J/NAyJmkLeATnvcjjymOAjT4EEOm
	 uOLbzssjXMNGyGCIKJulickhrq8dDwXOt2mPRnYXpIujl/XjJ/TCmGSvCPaSY01b5Jjf5
	 4effB6zM4ZfeBwoemjwgiLWOBvQZZv82A27wNFJ80t5eUl1YBhKM9j8YDGaspLK/iYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+4ZUHr/ODbcGpgVCJ2dkRO9bcWefxP6ynR0Sp7R3UsE=;
	b=FudWn7ZmpAC4hwb++H1DzZYwcENX083/NwxhOZE1LjgXtLEXzRTcr4zbSjQzRTK6trHA
	 ntcPgAUkhzLhpdtM529Du7B9nqVEG+RA4AX4qlPF3f+bgW1E2wQoNc6mNZQmBMD9AfZWa
	 uf40L1DBOQMlZVOoVg5CFu17tl2K1yo03Ts3ZJhRw5I3WqfxqoNGsBDhbWz30/tN4UThF
	 JSFr21j3J1AcFhtDz9PxfoHllB7og+o6WBgWiKcp6SlnorR5NywnT/hYve5LGRLdepTAP
	 Z1BdE7sy2OJ9gGLz2F1kfz3d6Z3tUYBAtcTKkNPWiQrOKECjiy7SFvDGBLXyZgH8sMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aGiKzKTd;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1031606A33D
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 23:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1031606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aGiKzKTd
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5fe5174so2344135c88.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 15:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796425838; x=1797030638; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+4ZUHr/ODbcGpgVCJ2dkRO9bcWefxP6ynR0Sp7R3UsE=;
        b=aGiKzKTdTlnc7HRkMCDnBzaF0lLoWZ37xV6KStZZoTF8wKFIDblIEO1H9iQ8JAzLpR
         0Q3H1h2+WAwhRxx3LluNsP77BZTsGz4fxB34zbgp0CGEL2lGlayb0iK6XsMdumAbcUsq
         3ia9bmfRM02TgDWBV0u3fhIXWvfsKqHWmGVQDb++XfaQXT4FOcJrjN7z8M8cxgWKeZ9j
         Q68yCxPbkECHY/w9INGDKvdNlS742MmSktIxSSWqNlotUj9HtqYWlkyxxtnmda7Nda+a
         ww1S8HsvjWiGRNRnP6rrALrGXZSvAl39KA9clKY339bb7JZQngs6MASRKRwTjovdrR2K
         9otg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425838; x=1797030638;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+4ZUHr/ODbcGpgVCJ2dkRO9bcWefxP6ynR0Sp7R3UsE=;
        b=LATrAzbbmyRO/jvMi2YCIrzskDS5GFpkgDA4tPCR67Lw7V5fE6OCbrJ4iugxE/rykV
         yLn3swfScSsStNe5AbTflKZCGUXFwnxYcg9xPA6riMucEndfpXA40/71e5VNwTgABT+P
         uWzLE6F0jUAGWd/zoml9y5q/P7I8EcxDepMlDiPLj+BLsjRT8caTL/4LBBeUwMLcqZJ9
         hIYd5/SrY0CsvLBPYiHddgIc2eSJ81TCwReulKZrVjlcZoK/2Cy0t1GQ/txUY8wnt1H8
         YKItFp+DWi+OlLZlWj5TTo/mxLRH7LidnrEHZDCUk31J40Xl06royYGoySAA/NXUFsUr
         I9Pg==
X-Forwarded-Encrypted: i=1; AL+hErEfZvBYXX1mBkPKOnerzWLzRgyTit0aB2BYNwDeNSwp5r8Sj9XZWHRIn9j9zeCH+8Jzrg5dyIabgHaBeEIvBg0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8J5pKYav7Paud/aBLfp+eKBUrlvx5aQe49IYffHMuYPc43kuej
	9ojF3b/KKCBf1R2YuzkL9WPKScKiJPiEpGqUlEyjkQU06Z/TpgDI/lhvs1geVt4VeCWdqoqPoDn
	kkH+35IzZBIm/hjENV9V9isULjA==
X-Received: from dlea12-n1.prod.google.com ([2002:a05:701b:420c:10b0:1a2:fac5:d706])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:ccd5:20b0:179:a1d0:be39 with SMTP id a92af1059eb24-1b5d724773bmr2613144c88.29.1796425837778;
 Fri, 04 Dec 2026 15:10:37 -0800 (PST)
Date: Fri,  4 Dec 2026 23:10:30 +0000
In-Reply-To: <20261204231030.3815575-1-almasrymina@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204231030.3815575-1-almasrymina@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204231030.3815575-7-almasrymina@google.com>
Subject: [PATCH net-next v5 6/6] selftests: net: add leased devmem RX and TX
 netdev unregister tests
From: Mina Almasry <almasrymina@google.com>
To: netdev@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, David Wei <dw@davidwei.uk>, 
	Pavel Begunkov <asml.silence@gmail.com>, Jens Axboe <axboe@kernel.dk>, 
	Weiming Shi <bestswngs@gmail.com>, io-uring@vger.kernel.org, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: text/plain; charset="UTF-8"

Extend nl_netdev.py to cover netdev unregistration and validation for
devmem RX and TX bindings on a virtual netkit device leasing an RX queue
from netdevsim:

1. devmem_lease_bind_rx_unregister_check: verifies direct bind-rx on a
   leased-out physical queue and mixed unleased/leased bitmaps on netkit
   are rejected with EOPNOTSUPP, and verifies clean immediate dmabuf
   detach both when netkit is deleted first (while netdevsim stays up)
   and when netdevsim is unregistered directly (cascading unregistration
   to netkit).
2. devmem_lease_bind_rx_netns_check: binds a leased RX dmabuf, moves
   netkit into a child netns, and verifies clean dmabuf detach and
   physical queue cleanup when the netns exits while the netlink socket
   remains open.
3. devmem_lease_bind_tx_unregister_check: binds a TX dmabuf to a netkit
   device backed by a leased netdevsim queue and verifies the physical
   TX mapping remains attached when netkit is deleted first and detaches
   immediately when netdevsim is unregistered.

Signed-off-by: Mina Almasry <almasrymina@google.com>
---
v4 -> v5:
- Add negative checks for direct bind-rx on leased-out physical queues
  and mixed unleased/leased bitmaps on netkit.
- Add devmem_lease_bind_rx_netns_check for netkit netns exit teardown.
- Update devmem_lease_bind_tx_unregister_check to verify the physical TX
  mapping remains attached when netkit is deleted first.

---
 tools/testing/selftests/net/nl_netdev.py | 223 ++++++++++++++++++++++-
 1 file changed, 219 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/net/nl_netdev.py b/tools/testing/selftests/net/nl_netdev.py
index dd0321c0b463a..bfc1e165df633 100755
--- a/tools/testing/selftests/net/nl_netdev.py
+++ b/tools/testing/selftests/net/nl_netdev.py
@@ -12,8 +12,10 @@ import os
 import struct
 from os import system
 from lib.py import ksft_run, ksft_exit, KsftFailEx, KsftSkipEx
-from lib.py import ksft_eq, ksft_ge, ksft_ne, ksft_raises, ksft_busy_wait
-from lib.py import EthtoolFamily, NetdevFamily, NetdevSimDev, NlError, defer, ip
+from lib.py import ksft_eq, ksft_ge, ksft_in, ksft_ne, ksft_not_in
+from lib.py import ksft_raises, ksft_busy_wait
+from lib.py import EthtoolFamily, NetdevFamily, NetdevSimDev, Netlink
+from lib.py import NetNS, NlError, RtnlFamily, cmd, defer, ip
 
 
 def empty_check(nf) -> None:
@@ -423,12 +425,22 @@ def _dmabuf_attach_count(dmabuf_fd) -> int:
     raise KsftFailEx(f"dma-buf {ino} not found in {path}")
 
 
-def _devmem_bind(bind, attrs) -> None:
+def _devmem_bind(bind, attrs, phys_attrs=None) -> None:
     """Run a devmem bind op, skip the test if the device can't do devmem."""
     try:
         bind(attrs)
     except NlError as e:
         if e.error == errno.EOPNOTSUPP:
+            if phys_attrs is not None:
+                try:
+                    bind(phys_attrs)
+                except NlError as probe_e:
+                    if probe_e.error == errno.EOPNOTSUPP:
+                        raise KsftSkipEx(
+                            f"devmem binding not supported: {probe_e}"
+                        ) from probe_e
+                    raise e from probe_e
+                raise
             raise KsftSkipEx(f"devmem binding not supported: {e}") from e
         raise
 
@@ -483,6 +495,206 @@ def devmem_bind_tx_unregister_check(_nf) -> None:
     nf_priv.close()
 
 
+def _create_netkit_single(rxqueues=2):
+    """Create a single-device netkit interface for queue lease tests."""
+    ifname = f"nk{os.getpid()}"
+    try:
+        with RtnlFamily() as rtnl:
+            rtnl.newlink(
+                {
+                    "ifname": ifname,
+                    "linkinfo": {
+                        "kind": "netkit",
+                        "data": {
+                            "mode": "l2",
+                            "pairing": "single",
+                        },
+                    },
+                    "num-rx-queues": rxqueues,
+                },
+                flags=[Netlink.NLM_F_CREATE, Netlink.NLM_F_EXCL],
+            )
+    except NlError as e:
+        if e.error in (errno.EOPNOTSUPP, errno.ENOENT):
+            raise KsftSkipEx(f"netkit single mode not supported: {e}") from e
+        raise
+    defer(cmd, f"ip link del dev {ifname}", fail=False)
+
+    link = ip(f"-d link show dev {ifname}", json=True)[0]
+    return ifname, link["ifindex"]
+
+
+def _queue_lease(nf, nk_ifindex, phys_ifindex, phys_qid=1):
+    try:
+        return nf.queue_create({
+            "ifindex": nk_ifindex,
+            "type": "rx",
+            "lease": {
+                "ifindex": phys_ifindex,
+                "queue": {"id": phys_qid, "type": "rx"},
+            },
+        })
+    except NlError as e:
+        if e.error == errno.EOPNOTSUPP:
+            raise KsftSkipEx(f"queue lease not supported: {e}") from e
+        raise
+
+
+def devmem_lease_bind_rx_unregister_check(nf) -> None:
+    """Verify leased RX devmem bindings detach cleanly on virt/phys unregister."""
+    for remove_virt_first in (False, True):
+        dmabuf_fd = _create_udmabuf()
+        defer(os.close, dmabuf_fd)
+        nf_priv = NetdevFamily()
+        defer(nf_priv.close)
+        nsimdev = NetdevSimDev(queue_count=2)
+        defer(nsimdev.remove)
+        nsim = nsimdev.nsims[0]
+
+        ip(f"link set dev {nsim.ifname} up")
+        with EthtoolFamily() as ef:
+            ef.rings_set({"header": {"dev-index": nsim.ifindex},
+                          "tcp-data-split": "enabled"})
+
+        nk_ifname, nk_ifindex = _create_netkit_single(rxqueues=2)
+        ip(f"link set dev {nk_ifname} up")
+
+        res = _queue_lease(nf, nk_ifindex, nsim.ifindex)
+
+        _devmem_bind(nf_priv.bind_rx, {
+            "ifindex": nk_ifindex,
+            "fd": dmabuf_fd,
+            "queues": [{"id": res["id"], "type": "rx"}],
+        }, phys_attrs={
+            "ifindex": nsim.ifindex,
+            "fd": dmabuf_fd,
+            "queues": [{"id": 0, "type": "rx"}],
+        })
+        ksft_ge(_dmabuf_attach_count(dmabuf_fd), 1)
+        phys_q = nf.queue_get({"ifindex": nsim.ifindex, "id": 1, "type": "rx"})
+        ksft_in("dmabuf", phys_q)
+        ksft_in("lease", phys_q)
+
+        if not remove_virt_first:
+            # Reject direct bind-rx on a leased-out physical queue.
+            with ksft_raises(NlError) as e:
+                nf_priv.bind_rx({
+                    "ifindex": nsim.ifindex,
+                    "fd": dmabuf_fd,
+                    "queues": [{"id": 1, "type": "rx"}],
+                })
+            ksft_eq(e.exception.error, errno.EOPNOTSUPP)
+
+            # Reject mixed unleased + leased queue bitmaps on the virtual device.
+            with ksft_raises(NlError) as e:
+                nf_priv.bind_rx({
+                    "ifindex": nk_ifindex,
+                    "fd": dmabuf_fd,
+                    "queues": [
+                        {"id": 0, "type": "rx"},
+                        {"id": res["id"], "type": "rx"},
+                    ],
+                })
+            ksft_eq(e.exception.error, errno.EOPNOTSUPP)
+
+        if remove_virt_first:
+            ip(f"link del dev {nk_ifname}")
+            phys_q = nf.queue_get({"ifindex": nsim.ifindex, "id": 1,
+                                   "type": "rx"})
+            ksft_not_in("dmabuf", phys_q)
+            ksft_not_in("lease", phys_q)
+            ksft_eq(_dmabuf_attach_count(dmabuf_fd), 0)
+            nsimdev.remove()
+        else:
+            nsimdev.remove()
+            ksft_ne(cmd(f"ip link show dev {nk_ifname}", fail=False).ret, 0)
+            cmd(f"ip link del dev {nk_ifname}", fail=False)
+        ksft_eq(_dmabuf_attach_count(dmabuf_fd), 0)
+
+        nf_priv.close()
+
+
+def devmem_lease_bind_rx_netns_check(nf) -> None:
+    """Verify leased RX devmem bindings detach cleanly on netns teardown."""
+    dmabuf_fd = _create_udmabuf()
+    defer(os.close, dmabuf_fd)
+    nf_priv = NetdevFamily()
+    defer(nf_priv.close)
+    nsimdev = NetdevSimDev(queue_count=2)
+    defer(nsimdev.remove)
+    nsim = nsimdev.nsims[0]
+
+    ip(f"link set dev {nsim.ifname} up")
+    with EthtoolFamily() as ef:
+        ef.rings_set({"header": {"dev-index": nsim.ifindex},
+                      "tcp-data-split": "enabled"})
+
+    nk_ifname, nk_ifindex = _create_netkit_single(rxqueues=2)
+    ip(f"link set dev {nk_ifname} up")
+
+    res = _queue_lease(nf, nk_ifindex, nsim.ifindex)
+    _devmem_bind(nf_priv.bind_rx, {
+        "ifindex": nk_ifindex,
+        "fd": dmabuf_fd,
+        "queues": [{"id": res["id"], "type": "rx"}],
+    }, phys_attrs={
+        "ifindex": nsim.ifindex,
+        "fd": dmabuf_fd,
+        "queues": [{"id": 0, "type": "rx"}],
+    })
+    ksft_ge(_dmabuf_attach_count(dmabuf_fd), 1)
+
+    with NetNS() as netns:
+        ip(f"link set dev {nk_ifname} netns {netns.name}")
+        ip(f"link set dev {nk_ifname} up", ns=netns)
+
+    ksft_busy_wait(lambda: _dmabuf_attach_count(dmabuf_fd) == 0, deadline=10)
+    phys_q = nf.queue_get({"ifindex": nsim.ifindex, "id": 1, "type": "rx"})
+    ksft_not_in("dmabuf", phys_q)
+    ksft_not_in("lease", phys_q)
+    nf_priv.close()
+
+
+def devmem_lease_bind_tx_unregister_check(nf) -> None:
+    """Verify leased TX devmem bindings detach cleanly on virt/phys unregister."""
+    for remove_virt_first in (False, True):
+        dmabuf_fd = _create_udmabuf()
+        defer(os.close, dmabuf_fd)
+        nf_priv = NetdevFamily()
+        defer(nf_priv.close)
+        nsimdev = NetdevSimDev(queue_count=2)
+        defer(nsimdev.remove)
+        nsim = nsimdev.nsims[0]
+
+        ip(f"link set dev {nsim.ifname} up")
+
+        nk_ifname, nk_ifindex = _create_netkit_single(rxqueues=2)
+        ip(f"link set dev {nk_ifname} up")
+
+        _queue_lease(nf, nk_ifindex, nsim.ifindex)
+
+        _devmem_bind(nf_priv.bind_tx, {
+            "ifindex": nk_ifindex,
+            "fd": dmabuf_fd,
+        }, phys_attrs={
+            "ifindex": nsim.ifindex,
+            "fd": dmabuf_fd,
+        })
+        ksft_ge(_dmabuf_attach_count(dmabuf_fd), 1)
+
+        if remove_virt_first:
+            ip(f"link del dev {nk_ifname}")
+            ksft_ge(_dmabuf_attach_count(dmabuf_fd), 1)
+            nsimdev.remove()
+        else:
+            nsimdev.remove()
+            ksft_ne(cmd(f"ip link show dev {nk_ifname}", fail=False).ret, 0)
+            cmd(f"ip link del dev {nk_ifname}", fail=False)
+        ksft_eq(_dmabuf_attach_count(dmabuf_fd), 0)
+
+        nf_priv.close()
+
+
 def main() -> None:
     """ Ksft boiler plate main """
     nf = NetdevFamily()
@@ -498,7 +710,10 @@ def main() -> None:
               page_pool_ifindex_leak_check,
               page_pool_stats_ifindex_check,
               devmem_bind_rx_unregister_check,
-              devmem_bind_tx_unregister_check
+              devmem_bind_tx_unregister_check,
+              devmem_lease_bind_rx_unregister_check,
+              devmem_lease_bind_rx_netns_check,
+              devmem_lease_bind_tx_unregister_check
               ],
              args=(nf, ))
     ksft_exit()
-- 
2.56.1.915.g69d5ec7298-goog

