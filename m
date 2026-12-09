Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.220.120.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859249;
	b=JQqUX0QX0U8iwNWz0xFKEvjdnXrshgoKQmOgxv/8DV4lbLerrCVrTOgEZFETiWibl3Uu
	 rs1H+sTtm6L9RbTC6AodHQkZcSsRHYh3zMOxziKN1LzhpvujVjFh/IoxmMNAgBS9tXO6G
	 vGwhYwy9lUsv7RDL+7Xy4m38tAKp8KaFpL1Pk8w26U0b3K2iBf2BIGh7R1ABRXa2weWze
	 cq5xby+6nXcFM7I+hbra/c1t3H9ENmkV/YfcTqaMTVDSZpQSt/5g4sGlA8h8rqv3EhzWp
	 Wkn9imcTdKjE2NyPbqvtyqGhXPamCoeuxuS0dGmR+vMmBeuaxqd0tDR/iz8Q5a6wUFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859249;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EQVkme835m24WffFXVt+Iagecc3mmATZL+7CsMYEPJs=;
	b=hShdrgnenJAaYUKP+IE0E6620myPxgiQnigtAU2CFZEVpY3P/YycVu2fUgeeO5psTbT4
	 2M0rDYGuMdSwn4TQiOtwVe+wvRa2rwjI0yGci+BJIAi2hjjBR4163p+AMzY+BujmCGPUH
	 +0ARqAgR52VQFCJH5IIHas3TflNaOXfHlsB6D8n7+TWYyHpTqIgqXGpWXK4MyCEDml0f6
	 ky+J9My0mxhwCeGuEnecjCFwfsDpVec6mNRkLvpEAlJzuUgcCAWv4KVVlmD7CGHD9ACC4
	 ZxUbozqjUGJuPgAyfdwIR9p3KyPcmrpY3MoC5iWxvv14zeRvv+K+qVSbrqDVTxcf25Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=grapheneos.org;
	spf=pass smtp.mailfrom=grapheneos.org;
	dkim=pass header.d=grapheneos.org header.i=@grapheneos.org header.a=rsa-sha256 header.s=default header.b=EHwJOj9Y;
	arc=none smtp.remote-ip=206.220.120.4
Received: from mail.grapheneos.org (mail.grapheneos.org [206.220.120.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBD6606A323;
	Wed,  9 Dec 2026 23:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBD6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=grapheneos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=grapheneos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=grapheneos.org header.i=@grapheneos.org header.a=rsa-sha256 header.s=default header.b=EHwJOj9Y
Received: by mail.grapheneos.org (Postfix) id 2028B3C08EEA3;
	Wed, 09 Dec 2026 23:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=grapheneos.org;
	s=default; t=1796859247;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EQVkme835m24WffFXVt+Iagecc3mmATZL+7CsMYEPJs=;
	b=EHwJOj9Y3tB7dhaTb8aVFWZ+yeFAb4FeX5OnC+gbIyRAXQC8ZUpNykq+Fl4Bff6WznRQbr
	6rVVD6SbQxC3V7sloceKuUjwI09prcR1vUJlwMR5j7OleaDxhhb8XmoXczkk7b6egsIpqv
	lmU8JdCg87C1XvtyBnB4/JAan9J1KFbINXGpGwLntqh+IkicBUjJcP1QxtzFlyDCT7VCOU
	G/52+Ff1f+CMlAqaxFVvSrbAQdbai5wLcuvOmk/eNIHT3eb5OK7hoDphcE56oeb1x5TmRZ
	s0CbMSuBAK2fgqKjo9jYyp0BgjdIx2k/EMWR4Kpwrrald7iwOYd9fT9wz9pzcg==
From: liamsmith827 <liamsmith827@grapheneos.org>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	liamsmith827@grapheneos.org,
	Liam Smith <liamsmith827@proton.me>
Subject: [PATCH net-next 2/2] selftests: net: test net.ipv4.fib_output_require_lookup
Date: Wed,  9 Dec 2026 23:33:31 +0000
Message-ID: <20261209233331.76979-3-liamsmith827@grapheneos.org>
In-Reply-To: <20261209233331.76979-1-liamsmith827@grapheneos.org>
References: <20261209233331.76979-1-liamsmith827@grapheneos.org>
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

From: Liam Smith <liamsmith827@proton.me>

The previous patch introduced net.ipv4.fib_output_require_lookup. Test
its behavior:

1. Link-local multicast with only a source address now consults the FIB.
2. Limited broadcast with only a source address now consults the FIB.
3. Link-local multicast with an explicit output interface now consults
   the FIB.
4. Limited broadcast with an explicit output interface now consults
   the FIB.
5. Non-link-local multicast with an explicit output interface now
   honors a prohibit rule that previously triggered on-link fallback.
6. Kernel-generated IGMP reports still bypass the FIB when the output
   interface is known, even with a prohibit rule in place.
7. Multicast with an explicit output interface still falls back to
   on-link delivery when the FIB lookup finds no route.

Signed-off-by: Liam Smith <liamsmith827@proton.me>
---
 tools/testing/selftests/net/fib_tests.sh | 67 +++++++++++++++++++++++-
 1 file changed, 66 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/fib_tests.sh b/tools/testing/selftests/net/fib_tests.sh
index e211ea5a945e..28c81474b845 100755
--- a/tools/testing/selftests/net/fib_tests.sh
+++ b/tools/testing/selftests/net/fib_tests.sh
@@ -14,7 +14,8 @@ TESTS="unregister down carrier nexthop suppress ipv6_notify ipv4_notify \
        ipv4_mpath_list ipv6_mpath_list ipv4_mpath_balance ipv6_mpath_balance \
        ipv4_mpath_balance_preferred ipv4_mpath_oif ipv4_mpath_oif_nh \
        ipv4_mpath_oif_vrf ipv6_mpath_oif ipv6_mpath_oif_nh ipv6_mpath_oif_vrf \
-       ipv6_saddr_vrf fib6_ra_to_static fib6_temp_addr_renewal"
+       ipv6_saddr_vrf fib6_ra_to_static fib6_temp_addr_renewal \
+       ipv4_output_require_lookup"
 
 VERBOSE=0
 PAUSE_ON_FAIL=no
@@ -3272,6 +3273,69 @@ ipv6_saddr_vrf_test()
 	cleanup
 }
 
+ipv4_output_require_lookup_test()
+{
+	local sysctl=net.ipv4.fib_output_require_lookup
+	local require_lookup expected flow
+
+	echo
+	echo "IPv4 fib_output_require_lookup test"
+
+	if [ ! -e /proc/sys/net/ipv4/fib_output_require_lookup ]; then
+		echo "SKIP: $sysctl is unavailable."
+		return
+	fi
+
+	setup
+
+	set -e
+	$IP -4 rule add pref 100 oif dummy0 prohibit
+	set +e
+
+	for require_lookup in 0 1; do
+		set -e
+		$NS_EXEC sysctl -qw "$sysctl=$require_lookup"
+		set +e
+
+		if [ "$require_lookup" -eq 0 ]; then
+			expected="dev dummy0 "
+		else
+			expected="RTNETLINK answers: Permission denied"
+		fi
+
+		for flow in \
+			"224.0.0.9 from 198.51.100.1" \
+			"255.255.255.255 from 198.51.100.1" \
+			"224.0.0.9 oif dummy0" \
+			"255.255.255.255 oif dummy0" \
+			"239.1.2.3 oif dummy0"
+		do
+			run_cmd "$IP -4 route get $flow 2>&1 | grep -Fq '$expected'"
+			log_test $? 0 "$flow (require_lookup=$require_lookup)"
+		done
+	done
+
+	if ! command -v jq >/dev/null; then
+		echo "SKIP: Bound IGMP test requires jq"
+	else
+		set -e
+		$IP link set dev dummy0 multicast on
+		tc_set_flower_counter "$ns1" 4 dummy0 "ip_proto 2"
+		$IP -4 addr add 239.1.2.4/32 dev dummy0 autojoin
+		set +e
+
+		slowwait 5 until_counter_is "> 0" \
+			tc_get_flower_counter "$ns1" dummy0 >/dev/null
+		log_test $? 0 "Bound IGMP bypasses FIB (require_lookup=1)"
+	fi
+
+	$IP -4 rule del pref 100
+	run_cmd "$IP -4 route get 239.1.2.3 oif dummy0 | grep -Fq 'dev dummy0 '"
+	log_test $? 0 "Bound multicast falls back on a route miss (require_lookup=1)"
+
+	cleanup
+}
+
 ################################################################################
 # usage
 
@@ -3367,6 +3431,7 @@ do
 	ipv6_saddr_vrf)			ipv6_saddr_vrf_test;;
 	fib6_ra_to_static)		fib6_ra_to_static;;
 	fib6_temp_addr_renewal)		fib6_temp_addr_renewal;;
+	ipv4_output_require_lookup)	ipv4_output_require_lookup_test;;
 
 	help) echo "Test names: $TESTS"; exit 0;;
 	esac
-- 
2.47.3

