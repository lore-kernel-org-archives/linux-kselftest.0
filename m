Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226094;
	b=1EY5NdIF+06FP7n/5fY8xsrQAwX8sA5UmMz6rH1RuhUPywBF9b71oKx0bjjIJ8KhmJkF
	 n+wKjPydqmqTte8iQMBVBcUGnguTFswZSkM2KQlZAQiy3KE3eWskytnpuhajvtqF7Ev3x
	 FuleD3XI+DS2ltgYH4fK+aJzVe5wRLLMCLWZP2qXE9Z6LGbHf+CXWVhgTrinj0UEvZkMw
	 cDbFEtM+xx5tfKT+HyWmpKZB53OnJ+zWU36ec5rg2hhEsOFVy4oSn6q/1OmP0+ZN6FwJl
	 voP1DlfpPtBOcvwXhLCNxpNdtH6PDO03RwAlRtDSWpoFK1+79wFly4uSDzgT1QKfMEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226094;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fjcaAvuCg3oRbuOVKD48XLrDh+hr+eiIZX03SExrvts=;
	b=NE/i92YjI3siYJXtgHTOf/oyfoP8Vk5FVhtqPbo+pNyou43BEOpCzuQVzxk6hlStNOZd
	 ekKLwCedbGSHL+W9ju1I/TstXr7qrEnmTmTgB/JiOXE2bmgMYgzN90edSngiSgji7MCD7
	 1ZujUr10W4K4aT2EjMWd5ZTX9N/gAk+2/9yEbKiDUZnQmYv+/K+Puy5pGGEHiYTpgIzFv
	 v/FWZQrDWIlZ+7+hT76/BcQ8o1ZK0BvoOt62BV3zF/2v5eOY6gSLDAr6ZlzIuSQ+h2Zhd
	 3+lFzTePcTt5l0SbsKlkIY0DgUKDHLWCh22zX53UDt7jZ9i56JvV8nLCqmY+ulhrQ1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQoqFVrw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F641606A33E;
	Wed,  2 Dec 2026 15:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQoqFVrw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C19471F00899;
	Wed,  2 Dec 2026 15:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796226093;
	bh=fjcaAvuCg3oRbuOVKD48XLrDh+hr+eiIZX03SExrvts=;
	h=From:Date:Subject:To:Cc;
	b=eQoqFVrwc4alsUXwOb5EPKtceTv5jL6qHG2OWLwUIyHYK7YqV/GzaFznhu+4pF5TB
	 bwXNQAryIdfB9ZR8Abg7X8XAYpsgs7imwFzKdc3or2s9QHlYEwp4ISEr+S2TQG30Iz
	 8LDcTc5/qpDugnuyexrIfJYEv42WT/jYDbWIpldm88rTlTZGcr+mHPRRgbBxYwBpXU
	 orPyhDMmYRpDxON5iX+1SLYpAixLv2PpahOo9I4ZfOfaRJ3GrjXoiljDCNkVXzuhpH
	 NuOhSG5uraHpuPL1X86+phNMaEATCqVD0PJGXFOB3a8d5WTvNZuP4hUGs2kiLiIVd7
	 XT4r52ECcgLyw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 02 Dec 2026 16:41:24 +0100
Subject: [PATCH net] selftests: net: nl_genl_mcast: unload drop_monitor if
 already loaded
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-net-genetlink-sft-skip-v1-1-87cb0f64d522@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQ6CMBBEf4XM2U3aakD9FcNBYIEVU0m3GhPCv
 7PoZZI3mXkLlJOw4losSPwRlVc08IcC7XiPA5N0xggulN6CImca2PIpcSLtM+kkM4XKd5fmeHK
 lO8POc+Jevj/xDbZG/S/13Ty4zbsS67oBltSW2n8AAAA=
X-Change-ID: 20261202-net-genetlink-sft-skip-271d9b340608
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 Anil Kaushik <anilkaushikwireless@gmail.com>, 
 Nicolas Dichtel <nicolas.dichtel@6wind.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2170; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=yY3vmsBBYtpNyA9SqgycUBx7oPsDjmhve94y5NKsfvk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIFbLQ7LIpDOf6o71my5W+p9uxnmfk2+91+qnl9WPfOQ
 IuJkUOso5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCLu/Qz/QxZO3HnUiW/ns4jn
 CapLIhYlhxUdLt+jyfyTzW4L9/cLhxkZznoek+qe8pdH+Lp/m2LUJIcdTCqbH7y+K182Wbr5W8I
 HHgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

The bind_before_family subtest is skipped when the NET_DM family is
already registered.

On the netdev CI, this happens each time nl_genl_mcast.py is executed
from the same VM after drop_monitor_tests.sh, which loads the
drop_monitor module via dwdump, and does not unload it.

Instead of skipping, try to unload drop_monitor first, and only skip if
NET_DM is still registered after that, e.g. when it is built-in or in
use. The subtest already unloads the module at the end.

Fixes: aa98cde56c48 ("selftests: net: test joining genetlink groups no family owns")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Note: drop_monitor_tests.sh could also unload the drop_monitor module at
the end, unless it was loaded before, but that is net-next material.
Here, only the issue causing troubles on NIPA is fixed.
---
 tools/testing/selftests/net/nl_genl_mcast.py | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/nl_genl_mcast.py b/tools/testing/selftests/net/nl_genl_mcast.py
index 32b4951f8816..b245a0088cff 100755
--- a/tools/testing/selftests/net/nl_genl_mcast.py
+++ b/tools/testing/selftests/net/nl_genl_mcast.py
@@ -102,9 +102,15 @@ def _unload_drop_monitor():
 
 def bind_before_family(ctrl) -> None:
     """A free ID joined with bind() stays unjoined when a family takes it."""
-    names = [fam['family-name'] for fam in ctrl.getfamily({}, dump=True)]
-    if 'NET_DM' in names:
-        raise KsftSkipEx("NET_DM is already registered")
+    def _registered():
+        return any(fam['family-name'] == 'NET_DM'
+                   for fam in ctrl.getfamily({}, dump=True))
+
+    if _registered():
+        # Likely loaded by another test, e.g. drop_monitor_tests.sh
+        _unload_drop_monitor()
+        if _registered():
+            raise KsftSkipEx("NET_DM is registered and cannot be unloaded")
 
     free = _free_ids(ctrl)
     with _sock() as sk:

---
base-commit: 7c13d5d5afb4ba2e8634fe5aa0a9f2bca235cb4b
change-id: 20261202-net-genetlink-sft-skip-271d9b340608

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

