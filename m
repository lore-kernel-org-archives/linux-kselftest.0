Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451564;
	b=F088wVIEnWqn4GSrv4SHtOIFMgotpK2VMvQbhezgxOaV610X2IhjBawp2CsY0QZFwQSx
	 VZZA0rNopfvbnWxoGC//qecb6DjnTon5ghfl5RVG0sAg5gCoe0hyyFBm3e+tzMEkkHPKM
	 /Inqjgdqo+6DZ2Ryur4Bi3vIspCQcxJDvhu7krRRhvnVu7i++uho9pF2vMn89ydYoxGV5
	 Y5of5cT2GVwYgxauYK8DeevdD/Y2tVkQETfvdaAQd5miZh9pZe8ZoAaaP+nKucmwUJM3P
	 X6OmoWyUVuQLWjt9ni6mnf2Li893BH1QMaTA2/u4S01P7fXwBQEd+6Wgvh8eFqIWQxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451564;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=W9ScbuB8CKEzv/GxolvP0dLFxE9ltXbrMOHO5QqSSIM=;
	b=xxoV8qfDOSyQOVvVeukYtsX+vbx86LetYEYkb8V2ck24xZy3gSaNtFYGHLfKNzpiES/N
	 27zt2QAyti/EqVsfejzwY3UTMYBQysncakn2Ef3Cp1mlPs7KmPuGIJ8Z3ZWhWMe2T4t0Y
	 wU5EtEUIjN0DjyCanm2DnSUHZ2B+kTBw3F/Uzi4DvrONHciA9X71Qe9n1b0Z4aln7Dv0D
	 n7PlO3Z2jU7WYbBlB6PpKFRCwTFtCdyTsiXNCJNI1LhPMHzG+mgzuLAYYutBKUf+vuP9M
	 lb796QUPrNqLoJDnWHFboiXiCLyEvF+SZdOfTcjkoPOBTP8I+znXJ86p0IA/v6OEJsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=LfJ32z0q;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821F1606A31F;
	Mon, 28 Dec 2026 09:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 821F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=LfJ32z0q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=W9ScbuB8CKEzv/GxolvP0dLFxE9ltXbrMOHO5QqSSIM=; b=LfJ32z0qTnv2
	kc/paFXB0Nlom3/lHj73XwqRYlIqvsM4T8oQRkqMJI2thvtkuoKRq7Fh6gNGh0WUtQ2zgpSt8TH0e
	7519ROejYjP2xLpJMG58YOBMcRUOEiTqsa4AfyGUF7hzLdAYVCsaGux7tdwysiWVR28Jda+u0kIYk
	UcZTr/lRTyEzTTfnqMU8VJyi3dvwbKIvjOWK78tcaH5tJCUgYg+nEzVQ/wrKrwJ+tit99ZYvdf9Gn
	RyUoo2nHt5pGwhhYZzfYDzOEC5z4yiH0Qvxs3s8+qoyRWcNZkREYGEHAfdhGSm0IreqOtThKpwpXu
	X1GG2emjn2IsZ8d+oXk3BA==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xi7Of-00B18N-1P;
	Mon, 28 Dec 2026 10:52:16 +0100
From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	David Ahern <dsahern@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Eva Kurchatova <eva.kurchatova@virtuozzo.com>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net] selftests: net: icmp.sh: turn off DAD in both namespaces
Date: Mon, 28 Dec 2026 11:51:47 +0200
Message-ID: <20261228095209.3787567-1-eva.kurchatova@virtuozzo.com>
X-Mailer: git-send-email 2.56.1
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

The namespaces reach each other through v4-via-v6 routes, so a
neighbour solicitation for them goes out from the link-local address,
and ndisc_send_ns() sends nothing while that is missing or tentative.
ns1 resolves 2001:db8:1::2 for the ping this way, and ns2 resolves
2001:db8:1::1 for the ICMP error the same way: the solicitation of ns1
gives it only the link-local address of ns1.

The neighbour entry sends three solicitations one second apart and
fails a second after the third. DAD of the link-local ends one to two
seconds after link watch creates it: a random delay below one second,
then one second of waiting. The margin is only the time the commands
between "link set up" and the ping take, so the third solicitation is
not sent whenever link watch or the DAD work runs that much late. Then
no ICMP error from 192.0.0.8 arrives:

  FAIL - expected 1 ICMP unreachable from 192.0.0.8, got 0

dad_transmits=4 on veth0 of ns1, set before the link comes up, makes
the test fail this way.

Turn DAD off in both namespaces before the veth pair is created. Set
"all" as well as "default", as fib_nexthops.sh does: DAD is skipped
only if both "all" and the device value are below one, and
net.core.devconf_inherit_init_net can make "all" start from a value
set on the host.

Fixes: 7e9838b7915e ("selftests/net: Add icmp.sh for testing ICMP dummy address responses")

Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
---
 tools/testing/selftests/net/icmp.sh | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/testing/selftests/net/icmp.sh b/tools/testing/selftests/net/icmp.sh
index 0714e8b34d12..dcc2b65907e8 100755
--- a/tools/testing/selftests/net/icmp.sh
+++ b/tools/testing/selftests/net/icmp.sh
@@ -37,6 +37,12 @@ trap cleanup EXIT
 # Namespaces
 setup_ns NS1 NS2
 
+# Neighbour solicitations of v4-via-v6 routes need a non-tentative link-local
+for ns in $NS1 $NS2; do
+	ip netns exec $ns sysctl -qw net.ipv6.conf.all.accept_dad=0
+	ip netns exec $ns sysctl -qw net.ipv6.conf.default.accept_dad=0
+done
+
 # Connectivity
 ip -netns $NS1 link add veth0 type veth peer name veth0 netns $NS2
 ip -netns $NS1 link set dev veth0 up
-- 
2.56.1

