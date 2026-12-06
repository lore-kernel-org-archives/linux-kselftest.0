Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598324;
	b=LAd1uU9unBVYedvDOGLBcrLrosm5DG0J0Y7cIOWys2ruCoyWTR75bG1iYmjd5477wLAc
	 bga7mgT9o1Os5FNf/Hamq/dRuSL0XIuinih+1KuMVS8sMIApRtuilu8UYqC9tDFnLUlt+
	 CRVwMsWaVL5Mp7NKWD3rp6McmeuFvKLoKeukoNattwobNGPp5DOhlrbCawix/AyuciXLe
	 ix9JYYXekTRL72yO+aR5Guy+akvwyqwAPS3yf+qaLyIwpD6CnCVSFlywDT9SIcIAD0GF7
	 vDtcR4rucI5iTudpdvNvahtthqsOwTOGTP1oIp9wMlJsTUFWWWIhL/0g494PHAA5qPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sO76kQukPGJqUCDbGxiwpCaITI5/xBliDub07W7yfao=;
	b=2k8yQNlBeZbC30NoLV7baJ09zRTFdT73TNwPcUjo8uylCHDp56KCoWuWLxrcmyuF0kx4
	 WVxcFbjdnLzbVBWVTfqnP9kYQVpjnjM07NTvwGSmz1RRQTdQPrZavFm0OWeg4uP7gqrZO
	 SXm3BVrOiN2z9FAh/+lZgkZ+Qj4fphSEaAPNHRFuQspkvp/KRUjOPZQFukq87JmLQd4UK
	 DyPb7rpXLtHrlAAOp9Zjk+KhYdJyFnAV9hQDz173EW7llnbWnpVfOsLkSdUJqqMaEfMj2
	 PPqJ9Ovy3mLA0Jxlql+U7p/cTlOjlJJBgPw7Ofo8wA4rfTDd8efbWcY6PqiSG3Y/BZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Bz7WONdk;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2379606BF4A
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 23:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2379606BF4A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Bz7WONdk
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c52640e8b95so344174666b.1
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 15:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598322; x=1797203122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sO76kQukPGJqUCDbGxiwpCaITI5/xBliDub07W7yfao=;
        b=Bz7WONdkCs1TN8zEq+fp7Xr9VC0Sx53E3UtRM121YVgDgialuir+HXmrJjypAFhPMq
         6VWwvIEjUd4ckgs2pYLrFzh0MuOux4OG4+RLjiE2Wd3OoSrzBB/yyc9HEirS2lYvniL8
         /8RmpT0GtKycT9nOn4kXzEa6lA/U5TZGQEyOb0FmcTNct5/NPhKfznZUdIvp2Nh9x47B
         8vQsWMCyOg8ym7pGK9zlacUBSjqGubCeVA5sLZckp9BGQI8n61OVhpFJCp4QhoYt7+Hj
         YEM5p75vK8UISVXH9KN16AOKiuV9viAHYuCRKxaEm/VoiHGcwuiU5wQlEN7K4MvZ2uzH
         Fwdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598322; x=1797203122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sO76kQukPGJqUCDbGxiwpCaITI5/xBliDub07W7yfao=;
        b=W32CpebF72qTiz6M0NZUdLg+4vMI/fzC9Gsm3iZDG7pZsnoOe54L35jRNz/jRPvDvJ
         od5g0WfU7ZS4XByiV0LG8JLVZXzQDQEMTm6eOspZ4qY12Lp7KzMybWZ+Zh/GPbIi5elv
         qyQ0Fbad8K3b3CacdKH0ElpFAMCibUNejcBTeuaBrOXpYZVvth6BfC4FWJSd2ZfNASNj
         rRSAy0Mxb5phD2CVR2T/HfPNpHAv6P7V8bKS55owzErZZ/CfhQQwSz/0rVat50ZP/MMJ
         nqgIs/Ov5JXucELahUUU10E18kICiOucN7KWcHWHFqCbAIWZinME3JpzojRvB9Q+/AZ1
         dWXw==
X-Forwarded-Encrypted: i=1; AL+hErEm5t9mRbkmR0n1LT6tN0Y+bidaijczHUL4SYS8Ivla2nt35JfqcxIa1HivXol58I09JGJblIak6+JrU1Q+JaE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RbiK7VTkVCYzupaUOvxAjIKYA7hXwGMcrYpShEtUINA4t8GHM
	8I6vaAFgjDfwghwnCwAwz9pVvowxanSif64PM2lRRegeIi549PnMOUYtBMfBPFOb+w==
X-Gm-Gg: AZFdTZdyJArVPWqBuvG/NJAQc0BoZEK5C8KIe0FMhml7DmhIzQMDclWy89xh/Bl3tWb
	P/z4TsPxu1GxU7BX34Kg7yUYmKc0+uTZ1Hhw1d2R02UQvrCw0xQXpbHR+tLUSyewS8niOzkXGWt
	S6Vj/ceokyErsDRBA3s7nLZ1z63l+BFfdwUmzpm5J7MpZzXCSpIAYmmQJl2aKMeniVqXSClS+kZ
	dDv31fwAuX8gPF6GZOO94MJh/MGsIkPlTCPZgfqDJpUshhyFb3aPCJiTGdsxHyXYUYYJ6ebeM7o
	WAGZKQJhU3P+c4qSx/MK2zKPCGuWJM28DMR6sf/Q69FTqJe4Qqv/ctjidJHhluFBs7Bgji+SMXu
	f4t6pezxQGG+dcfZSS92X3qkJkFtz2rcQlAHLB0I4EuRoeKQURHFa13eh6ayWpdfp8i7RV2pFdX
	+gDyKTJDAGy2AwY2Eo0gV4jXLwVZJSd0DOOmcyc7S4ouk0P91BTO0qdgE0v1UVaPNahSk0bOPMk
	tF52yq7b+nMSUDY8wsBUHotBXNCEY0dFLbgBmS5Llf686lrUBSwtlygbDANOSMO3UIsHLqkInqT
	6LFP2J7AHIYQU6Tmo4JVPQ4RPkmxgBQaiOYilfCVs8fg2AOHhJqca6xjfqIiGsDlzx/dbEQDKUQ
	Vix8osXzFjFQAd+csYab6Ss3nWH4JVK1WcyPW5b5cTMfPTUzDNLhl6LWW/TGbteOkdn4vvqYJ0D
	ay8ZCjhN2lWjz9D6nAFgdSuBfi6pVJLwp+hk7N8nZ37SMVAni6KNqGgbNeCww/qC65bTliZFPdK
	NHh+Y2Znavk6aUGbPNdumuanAbuLrifdNQXIJLC1p7OfyfLVVSuLZ5EurFI3s3hBNAgobMgB1Wr
	hrJuqLqj4VzcBxz1juVl43YuzSRyWUIjzzbpITCCuTZk
X-Received: by 2002:a17:907:f506:b0:c52:6c3a:58e4 with SMTP id a640c23a62f3a-c526c3a659bmr444076066b.10.1796598322452;
        Sun, 06 Dec 2026 15:05:22 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm369946266b.42.2026.12.06.15.05.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:21 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Felix Fietkau <nbd@nbd.name>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf v2 4/4] selftests: netfilter: nft_flowtable.sh: cover the bridge pvid kept on a port
Date: Mon,  7 Dec 2026 00:05:16 +0100
Message-ID: <20261206230517.631458-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230517.631458-1-julius@bairaktaris.de>
References: <20261206230517.631458-1-julius@bairaktaris.de>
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

Add a case with the address on the vlan filtering bridge br0 itself,
whose PVID is VLAN 10, and veth0 an untagged member of VLAN 10. ns1
sends its frames tagged with VID 10 and receives the replies untagged.

With VLAN 10 the PVID of veth0 as well, the flow is offloaded. With PVID
20 on veth0, an untagged frame from veth0 belongs to VLAN 20, so the
flow must not be offloaded and both forward counters see the whole file.
Once br0 has VLAN 20 untagged as well and ns1 sends untagged, such a
frame reaches br0 untagged and the flow is offloaded again.

All cases run for IPv4 and IPv6.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../selftests/net/netfilter/nft_flowtable.sh  | 113 ++++++++++++++++++
 1 file changed, 113 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/nft_flowtable.sh b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
index 22b5a7b888c62..ae38745f73082 100755
--- a/tools/testing/selftests/net/netfilter/nft_flowtable.sh
+++ b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
@@ -977,12 +977,125 @@ ip -net "$nsr1" addr add dead:1::1/64 dev veth0 nodad
 ip -net "$nsr1" link set up dev veth0
 }
 
+# Another test:
+# the address is on the vlan filtering bridge br0 itself, whose pvid is
+# VLAN 10, and veth0 sends VLAN 10 untagged.  ns1 sends frames tagged with
+# VID 10 and gets them back untagged.
+test_bridge_self_pvid() {
+local pvid
+
+if ! ip -net "$nsr1" link add name br0 type bridge vlan_filtering 1 \
+     vlan_default_pvid 0 2>/dev/null; then
+	echo "SKIP: could not add vlan filtering bridge"
+	[ "$ret" -eq 0 ] && ret=$ksft_skip
+	return
+fi
+ip -net "$ns1" link add name br0 type bridge \
+	vlan_filtering 1 vlan_default_pvid 0
+ip -net "$nsr1" addr flush dev veth0
+ip -net "$nsr1" link set veth0 master br0
+ip -net "$nsr1" link set up dev br0
+bridge -n "$nsr1" vlan add vid 10 dev br0 pvid untagged self
+ip -net "$nsr1" addr add 10.0.1.1/24 dev br0
+ip -net "$nsr1" addr add dead:1::1/64 dev br0 nodad
+ip netns exec "$nsr1" sysctl net.ipv4.conf.br0.forwarding=1 > /dev/null
+
+ip -net "$ns1" addr flush dev eth0
+ip -net "$ns1" link set eth0 master br0
+ip -net "$ns1" link set up dev br0
+bridge -n "$ns1" vlan add vid 10 dev eth0 pvid
+bridge -n "$ns1" vlan add vid 10 dev br0 pvid untagged self
+ip -net "$ns1" addr add 10.0.1.99/24 dev br0
+ip -net "$ns1" addr add dead:1::99/64 dev br0 nodad
+ip -net "$ns1" route replace default via 10.0.1.1
+ip -net "$ns1" route replace default via dead:1::1
+ip -net "$ns2" route add default via dead:2::1
+
+for pvid in 10 20; do
+	bridge -n "$nsr1" vlan add vid 10 dev veth0 untagged
+	bridge -n "$nsr1" vlan add vid $pvid dev veth0 pvid untagged
+
+	ip netns exec "$nsr1" nft reset counters table inet filter >/dev/null
+
+	if [ $pvid -eq 20 ]; then
+		# veth0 sends VLAN 10 untagged, but its pvid is VLAN 20: an
+		# untagged frame from veth0 is not in VLAN 10, so no flow.
+		if test_tcp_forwarding "$ns1" "$ns2" 1 4 10.0.2.99 12345; then
+			check_counters_slowpath \
+				"bridge self pvid, other port pvid"
+		else
+			echo "FAIL: bridge self pvid, other port pvid" 1>&2
+			ret=1
+		fi
+		if test_tcp_forwarding "$ns1" "$ns2" 1 6 \
+				       "[dead:2::99]" 12345; then
+			check_counters_slowpath \
+				"IPv6 bridge self pvid, other port pvid"
+		else
+			echo "FAIL: IPv6 bridge self pvid, other port pvid" 1>&2
+			ret=1
+		fi
+		break
+	fi
+
+	if test_tcp_forwarding "$ns1" "$ns2" 1 4 10.0.2.99 12345; then
+		check_counters "bridge self pvid, tagged from ns1"
+	else
+		echo "FAIL: flow offload for ns1/ns2 with bridge self pvid" 1>&2
+		ip netns exec "$nsr1" nft list ruleset
+		ret=1
+	fi
+	if test_tcp_forwarding "$ns1" "$ns2" 1 6 "[dead:2::99]" 12345; then
+		check_counters "IPv6 bridge self pvid, tagged from ns1"
+	else
+		echo "FAIL: IPv6 flow offload for ns1/ns2" \
+		     "with bridge self pvid" 1>&2
+		ip netns exec "$nsr1" nft list ruleset
+		ret=1
+	fi
+done
+
+# br0 has VLAN 20, the pvid of veth0, untagged as well: an untagged frame
+# from veth0 reaches br0 untagged, so the flow is offloaded.  ns1 sends
+# its frames untagged.
+bridge -n "$nsr1" vlan add vid 20 dev br0 untagged self
+bridge -n "$ns1" vlan add vid 10 dev eth0 pvid untagged
+ip netns exec "$nsr1" nft reset counters table inet filter >/dev/null
+if test_tcp_forwarding "$ns1" "$ns2" 1 4 10.0.2.99 12345; then
+	check_counters "bridge self pvid, port pvid untagged on br0"
+else
+	echo "FAIL: bridge self pvid, port pvid untagged on br0" 1>&2
+	ret=1
+fi
+if test_tcp_forwarding "$ns1" "$ns2" 1 6 "[dead:2::99]" 12345; then
+	check_counters "IPv6 bridge self pvid, port pvid untagged on br0"
+else
+	echo "FAIL: IPv6 bridge self pvid, port pvid untagged on br0" 1>&2
+	ret=1
+fi
+
+# restore test topology
+ip -net "$nsr1" link delete br0 type bridge
+ip -net "$ns1" link delete br0 type bridge
+ip -net "$ns2" route del default via dead:2::1
+
+ip -net "$ns1" addr add 10.0.1.99/24 dev eth0
+ip -net "$ns1" route add default via 10.0.1.1
+ip -net "$ns1" addr add dead:1::99/64 dev eth0 nodad
+ip -net "$ns1" route add default via dead:1::1
+ip -net "$nsr1" addr add 10.0.1.1/24 dev veth0
+ip -net "$nsr1" addr add dead:1::1/64 dev veth0 nodad
+ip -net "$nsr1" link set up dev veth0
+}
+
 test_ipip
 
 test_bridge
 
 test_bridge_vlan_pvid
 
+test_bridge_self_pvid
+
 KEY_SHA="0x"$(ps -af | sha1sum | cut -d " " -f 1)
 KEY_AES="0x"$(ps -af | md5sum | cut -d " " -f 1)
 SPI1=$RANDOM
-- 
2.53.0

