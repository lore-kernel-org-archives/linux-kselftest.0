Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798518555;
	b=bi57cCUZkBYLBdaGRXK/yqFKfF3bGjIoLLQAm/xrzGuypgi5UqqQx/WDYblhASlXfKQp
	 Kp4h1wGIQIqTw9ITDJMLtcMABIcd28fb573vG7MebgXk4zkgY2h20N2FF621VKxXeOMK/
	 mf5CjMfNE9MEcY1ciNRMxIDcN/5KQnimdjB2gFNB/pkadYZ973VhqUbpgbW9HGAI4ZFRO
	 28yjPgVAPuKeR9ULVUs8zawZlWRdyulanlwmd10/4UbLYVGsW9VGSI+3aapllp0r3jSRo
	 3cChilUP1Rh6PApb6OTdbwVaAmNUneExEqJktMmoa8LltPLcBwXAQHQZkl667zeXO+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798518555;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=m1yBTxZ0scTJLXlryOziA7VqDi6Y3MUDnieCxtTjILw=;
	b=okbMZFw0d3n9AHqC9+1UUy5SAWTFNQr2o3ay2d9DXb67BbHEQ+o97StfN0pk5CgUfbBa
	 A9GUsdnmGG0txLkEVZR7ATlIeiumCWRsuDyZjFyfea2+Fw3+dwC5fnck74X+2KPUPcxq4
	 umDWEiFERrNxZPp5LyFrPByy6gOKVIjuipDnOnCy5PVm7m/9Yn1v2jya35DbVqe6w4NfI
	 EZ0yQnxRN3gPqcCy4E7+sWJhq6IAM8BZ1sqYDv+nBIVTwThrsBCzItvVQyPY0NUutqCaS
	 a+cYKr6deMgCNoG83k29uKv27PE55HGq+1aJergnesbODw7azMZvwobwv1ixjUA7nVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=pQFh7X5P;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26542606A31F;
	Tue, 29 Dec 2026 04:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26542606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=pQFh7X5P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=m1yBTxZ0scTJLXlryOziA7VqDi6Y3MUDnieCxtTjILw=; b=pQFh7X5P/nG2
	fg4/lrfJxIklGyJP5a87PnGQi2r9ZFZ3gQYF3SXdIQANVmiTtx8l7t8GthG/CtHz0FYnPazxAOMhO
	IkBVPaxW1eks1mIzqhukGQzoXSrses+6kKfJiJ7CinTtAhzItZGS/VjtPe0sy/zgwNKf2O0bA4ryw
	6WlZplj1D4BLr191w2EImUYyixCpH2QEksXDO7qH4l/AD+QepQ2akAGf+8T6GrgZfILkeAyNSuHQb
	Q2oUt5DKfdxQj8jZCf5LeaS1zwx/XngIGagi/HIYJTEGkez2185dpN6PRZurwUTrbmvkZyS7Cm+KJ
	OlK/higjZsFJWfv8VcaRSg==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xiOpK-00FUec-2j;
	Tue, 29 Dec 2026 05:28:57 +0100
From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
To: Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Adrian Moreno <amorenoz@redhat.com>
Cc: linux-kernel@vger.kernel.org,
	Eva Kurchatova <eva.kurchatova@virtuozzo.com>,
	netdev@vger.kernel.org,
	dev@openvswitch.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next] selftests: openvswitch: flush the upcall listener's first line
Date: Tue, 29 Dec 2026 06:28:44 +0200
Message-ID: <20261229042851.4185779-1-eva.kurchatova@virtuozzo.com>
X-Mailer: git-send-email 2.98.0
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

openvswitch.sh waits for "listening on upcall packet handler" in the
output file of the ovs-dpctl.py upcall listener, but the line stays in
the stdout buffer until a MISS upcall, printed with flush=True, flushes
it. test_tunnel_metadata thus fails its 5 second wait unless some other
packet reaches the listener first.

Flush the line when it is printed.

Fixes: 30d772a03582 ("selftests: openvswitch: add psample test")
Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
---
 tools/testing/selftests/net/openvswitch/ovs-dpctl.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/openvswitch/ovs-dpctl.py b/tools/testing/selftests/net/openvswitch/ovs-dpctl.py
index 1615843c225e..160e83389532 100644
--- a/tools/testing/selftests/net/openvswitch/ovs-dpctl.py
+++ b/tools/testing/selftests/net/openvswitch/ovs-dpctl.py
@@ -2219,7 +2219,7 @@ class OvsPacket(GenericNetlinkSocket):
         self.bind(OVS_PACKET_FAMILY, OvsPacket.ovs_packet_msg)
 
     def upcall_handler(self, up=None):
-        print("listening on upcall packet handler:", self.epid)
+        print("listening on upcall packet handler:", self.epid, flush=True)
         while True:
             try:
                 msgs = self.get()
-- 
2.56.1

