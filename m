Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079911;
	b=m1MqTGzn7kZojaW8CbErU6SV1yRt7zA77dqZG4U7EWUKgwtYobQJOAnJMKSN6qDg4snj
	 bJqjHXYxr1AWnp0cZ31ln2tRSwAcSyer1wwoUYp0xjawIItadcaljXdUq97bRuTxIuQDZ
	 6ahrmsAugLXLZ9kuJ/6GayLNMEmKrRmb9owp5muON+JUtwXPBhK9faaZXP3ll1xQFZD4m
	 mGn3AgKZH3vjddG7UhsnsyRrHy18jUBK+QeHEvmCaLGSXIKdx2PizXctbCfelLNWRYWLb
	 LfW4QUAP8aWRr0Kedur883cnHu8ruvPG9o9PhqVq2s8kNbxZJ0Bc5YvvkyiSpfbKdzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079911;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W4cI/hFTvK36dvcuA92ibWj58/l77mKfqSuHGL2KgkA=;
	b=xL6kKSFbo+q+C6CseDTZJPXpI8EaBT0rjBzbtZNIIWflYYZgn14/lij5zxPXROsinDvs
	 4dwCsrrePWE1TZcTkhsS6lrSMOn15tuZA/h3Vo320AFM+E1duApOHTqbZiZsEMuKdpCCb
	 va5rDPHbtycAMAGGRLVsgxCF/GhxfHLz3fHE0ALojmhGJP8ObFfDmHKYgNBUyZCIeLk8c
	 Q070nGMCmCJHeOoAcNRr8xKO6zE+qUi28vZFLKSbJz9qymLPQkFRVFI8SRBulbz6prDIL
	 nX7MnAM0Qip44b/n5yiR5MyNZrtCjDDWrsYrgJyTy73oTZqfEbTilAR99qh4LhGMEyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=nCcBLtRT;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2FD606A31D;
	Sat, 12 Dec 2026 12:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A2FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=nCcBLtRT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=W4cI/hFTvK36dvcuA92ibWj58/l77mKfqSuHGL2KgkA=;
  b=nCcBLtRTZmzMLccA/zBDv3I+mV9WVH3+OxeLC7iuh9FztHl8kM1aCD2p
   tEO1FQI0096QxHgiA4gdlOIh9Y2unlrY7xgYezD+eb9WiHw9M7E53H80o
   sbY7XGnAYaCn11xwTpFrc6mdf2QjOoxhkERiL0fhQLSOOVKBo1KB9UwSN
   I=;
X-CSE-ConnectionGUID: /2Hl5wniQfS85OrI87Trgg==
X-CSE-MsgGUID: LF7EXeX8QuehPXx3doqJWQ==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=yifei.sun@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,96,1794870000"; 
   d="scan'208";a="310185427"
Received: from 193.186.140.88.rev.sfr.net (HELO macbook.tail650e82.ts.net) ([88.140.186.193])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 13:51:40 +0100
From: Yifei Sun <yifei.sun@inria.fr>
To: netdev@vger.kernel.org
Cc: Yifei Sun <yifei.sun@inria.fr>,
	idosch@nvidia.com,
	dsahern@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v3] selftests: net: test IPv4 and IPv6 nexthop fallback
Date: Sat, 12 Dec 2026 13:51:27 +0100
Message-ID: <20261212125127.43075-1-yifei.sun@inria.fr>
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

Check that a lookup bound to dummy0 selects the preferred route, while
one bound to dummy1 falls back to another route in the same trie leaf.
Cover both a shorter prefix and a higher metric for the same prefix.
Run the same checks with legacy nexthops and for IPv6.

Signed-off-by: Yifei Sun <yifei.sun@inria.fr>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
---
v3: Rebased onto net-next and fixed subject wording.
v2: https://lore.kernel.org/netdev/20261126162538.2509994-2-yifei.sun@inria.fr/
v1: https://lore.kernel.org/netdev/20261121182031.36626-2-yifei.sun@inria.fr/

 tools/testing/selftests/net/fib_tests.sh | 92 ++++++++++++++++++++++++
 1 file changed, 92 insertions(+)

diff --git a/tools/testing/selftests/net/fib_tests.sh b/tools/testing/selftests/net/fib_tests.sh
index e211ea5a945e..84d7b5cd15ea 100755
--- a/tools/testing/selftests/net/fib_tests.sh
+++ b/tools/testing/selftests/net/fib_tests.sh
@@ -14,6 +14,8 @@ TESTS="unregister down carrier nexthop suppress ipv6_notify ipv4_notify \
        ipv4_mpath_list ipv6_mpath_list ipv4_mpath_balance ipv6_mpath_balance \
        ipv4_mpath_balance_preferred ipv4_mpath_oif ipv4_mpath_oif_nh \
        ipv4_mpath_oif_vrf ipv6_mpath_oif ipv6_mpath_oif_nh ipv6_mpath_oif_vrf \
+       ipv4_oif_fallback ipv4_oif_fallback_nh ipv6_oif_fallback \
+       ipv6_oif_fallback_nh \
        ipv6_saddr_vrf fib6_ra_to_static fib6_temp_addr_renewal"
 
 VERBOSE=0
@@ -3228,6 +3230,92 @@ ipv6_mpath_oif_vrf_test()
 	cleanup
 }
 
+check_oif_fallback()
+{
+	local dst=$1 dev=$2 prefix=$3 metric=$4
+	local out
+
+	out=$($IP -o route get fibmatch "$dst" oif "$dev") || return 1
+	[[ $out == "$prefix "* && " $out " == *" metric $metric "* ]]
+}
+
+oif_fallback_test_common()
+{
+	local family=$1 mode=$2
+	local addr gw1 gw2 dst longer shorter
+	local -a nh1 nh2
+
+	echo
+	echo "IPv$family output interface fallback ($mode nexthops)"
+
+	if [ "$family" = 4 ]; then
+		addr=192.0.2.1/24
+		gw1=198.51.100.2
+		gw2=192.0.2.2
+		dst=203.0.113.1
+		longer=203.0.113.0/25
+		shorter=203.0.113.0/24
+	else
+		addr=2001:db8:2::1/64
+		gw1=2001:db8:1::2
+		gw2=2001:db8:2::2
+		dst=2001:db8:10::1
+		longer=2001:db8:10::/64
+		shorter=2001:db8:10::/48
+	fi
+
+	setup
+	set -e
+	$IP link add dummy1 up type dummy
+	$IP address add "$addr" dev dummy1
+
+	nh1=(via "$gw1" dev dummy0)
+	nh2=(via "$gw2" dev dummy1)
+	if [ "$mode" = object ]; then
+		$IP nexthop add id 1 "${nh1[@]}"
+		$IP nexthop add id 2 "${nh2[@]}"
+		nh1=(nhid 1)
+		nh2=(nhid 2)
+	fi
+
+	$IP route add "$longer" "${nh1[@]}" metric 100
+	$IP route add "$shorter" "${nh2[@]}" metric 100
+	set +e
+
+	check_oif_fallback "$dst" dummy0 "$longer" 100
+	log_test $? 0 "Lookup on the preferred route's device"
+	check_oif_fallback "$dst" dummy1 "$shorter" 100
+	log_test $? 0 "Fallback to the shorter prefix"
+
+	set -e
+	$IP route add "$longer" "${nh2[@]}" metric 200
+	set +e
+	check_oif_fallback "$dst" dummy1 "$longer" 200
+	log_test $? 0 "Fallback to the higher metric for the same prefix"
+
+	cleanup
+}
+
+ipv4_oif_fallback_test()
+{
+	oif_fallback_test_common 4 legacy
+}
+
+ipv4_oif_fallback_nh_test()
+{
+	oif_fallback_test_common 4 object
+}
+
+ipv6_oif_fallback_test()
+{
+	oif_fallback_test_common 6 legacy
+}
+
+ipv6_oif_fallback_nh_test()
+{
+	oif_fallback_test_common 6 object
+}
+
 ipv6_saddr_vrf_check()
 {
 	local saddr="$1"
@@ -3364,6 +3452,10 @@ do
 	ipv6_mpath_oif)			ipv6_mpath_oif_test;;
 	ipv6_mpath_oif_nh)		ipv6_mpath_oif_nh_test;;
 	ipv6_mpath_oif_vrf)		ipv6_mpath_oif_vrf_test;;
+	ipv4_oif_fallback)		ipv4_oif_fallback_test;;
+	ipv4_oif_fallback_nh)		ipv4_oif_fallback_nh_test;;
+	ipv6_oif_fallback)		ipv6_oif_fallback_test;;
+	ipv6_oif_fallback_nh)		ipv6_oif_fallback_nh_test;;
 	ipv6_saddr_vrf)			ipv6_saddr_vrf_test;;
 	fib6_ra_to_static)		fib6_ra_to_static;;
 	fib6_temp_addr_renewal)		fib6_temp_addr_renewal;;

base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.56.1

