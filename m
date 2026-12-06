Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598321;
	b=M85okIjkqPBZsFQ47M4DRaGE4KoE3KMfEdfpDNJA/mt/iAX5Xyse/luL6LV7vDxbIJR1
	 W/16nF+TJ/4OMxzt/vdNU79tnXXN168dON7VVob86XFMR0SY6DYf4sy68ItTX1c4uOupa
	 t+iRta9UxZlWshhWSg2J2Wgy9U/cz5hvphxwxkLbRgewkUo558YLczQ6riCLyD9jRc22a
	 cjAb/HDMKgblMUBpoolfQ+OmyXp/uQZg1M85dMn7P9RDV+GV9iA2zorHgxV60iES7YVw5
	 mXTN5zLayvUJL4B+xp7xQOvhlBNxLVNTWVfJ3at6gDgfa7jwdO7XxTgN8ZUeMJFrG6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H7e8geo1Lk3sK1aweyfFGf5fkk5lEGgYyMvxoG67CUg=;
	b=tvEAZO12Rth9287OI3Ke6Qx5qURMP/nfsQ7V7OCY9/HhQ+ytfXUbMYKINEwvz5LQ/q6X
	 orXFwtIqPMh6RcvzoRoW0p0/iP9nP//K/xqUBvvhWHbe+XDpZaYPqmT30CVuLwsrY9ctB
	 l21Mg5bAo6GYCs4/2Nb0fWr0x1Zg9PP7ef1U4Gl337qfVgkD5mJ2PeKYRWi9FjXhy49Kh
	 JoFQEiIz1ClxgimpHauCYj2u6jK5mVv4XKtmbq2XHVYnWyKAcwyTvTVVse82i+ztCBrmH
	 WQkKRVb7YgMtBsgRQbSN4Itfvw1C8ITqlxfVzA8nZCCrp+7s5LeVccw5+3jlRa7HV4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="E/QR1hpp";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E87860A3810
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 23:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E87860A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=E/QR1hpp
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5255770bf8so478973766b.0
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 15:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598320; x=1797203120; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7e8geo1Lk3sK1aweyfFGf5fkk5lEGgYyMvxoG67CUg=;
        b=E/QR1hppjsib9L2cb8qBCEQVkxqeJGpU4VX014FQjmM2VRlxoYa7Ljemz7fa08oQu8
         NR7vdXMtsbwPe/g+If1mgUkNvzcSpz91ncX0VB0U+rl7OMLZ2IqNLKRxV7NTfsmoUlVS
         O8D0wxx3NEnM5+TvsSZTqI4vzBnd0m5yqhQmz4SEyQ1tYhweKuuVFgbkZA9PFgCxO7C5
         gohONxV1Mtywf+0eB3+e+c6A6AhneJEnE1lG4/eQQxaaOdsmR4ZT+5HP5SSOYGYuBc9y
         F7Oy4wKYJLF78gMUTN25AkGCrMUaqa8Ch4jBDM8XGUvIS3WQvWQ3da7RnQAzUlBsCvxT
         HStw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598320; x=1797203120;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H7e8geo1Lk3sK1aweyfFGf5fkk5lEGgYyMvxoG67CUg=;
        b=k8cEV/JduXCytlh7T11qIhLiFjLDdGoYal4gz7IJDbbBR1aCYBYsmy1K+p/aanzDIk
         xOxpIRGPme3y9vCE41xELzP7rvCuz1IENSK4kMiZB5RDZQZzrZwTu7lnEtQJrWHP+1J/
         T6ZqH23nbPau0RJ1tzx39oDi2fWmQ+qYBPBGXoEm7ehjPoPG6KfWiGuL03VzrcoYmUtx
         F0vxCRss7uf4SqLZQcUWWz1mGrBiW8J/7eSf12J2Mo43HisA39sVQ4SF8UHKpPcsOT/T
         9tptQpDJYDjTJPAwA6fqnDg6ABbl3b6gDSnOpIusJYr97K66jc0FWDo2o5PFogbMUWgd
         nPww==
X-Forwarded-Encrypted: i=1; AL+hErEq2yRiGM8hTCveolkSa5WAXBVkulDxLIurBeLBQpDcMPNrLLvpZ3WRe3rzv+pQJx6EMhxDjC+5fGCb7FoF47Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmi9NWmjrj4JfEdhXpmuKYCHB6ItKd+FHPxSMRxbUcWdnpHUxw
	Ntcw33JzSHx8YCJvIbJGH/EK6PQgLH+wvCvVCd002zve6Bwe1BwZ5GWpGdb35x9tJg==
X-Gm-Gg: AZFdTZeUg1uVT3+gyld060JrmwK7bX+26ryuN/zDch5o8AEgRHLvP79zOIZi2Re9ciB
	8mLo5bHBhRc+nwZk64kok7xm2Kb1UXqpc6eFhb2utu3zu+vz6rYHdTeIjnkJMzY5AVTIZgpsOt2
	H+FtNsJSIXrGV/Zdp9TBzmwz2vIRyBhKRkpGqBoJzhXJmvHFTGZz2t5TRxvB/5JkdmcZOuT4qCM
	mtAofhHn3YIiZJ0ieUs0mBa7Wjb+ee4XOLImEyMhzqEuluzUnz2qlhywBuz818/D2F2gCmGegYx
	3rLKD0Iim5QMIzf1KZv6i8xX6fsjfe1vRRzsULxvUtX5+Yk6ZBZNlUjOLbKOUM4sIDDg42GEG4K
	2OfUhmvjR7BH2KAqnmobAaQn17f67Ox1dTy6IAQTch5Xg9YDMac7YjZyp6+i7+/vDXyAOdBKWSm
	ZrrZCK/gM/NmfEyotrnVioYw1oa2Jknmgzo6HgeSam1F+0entyIHTp6N7yH+iRrVya/jDslfVZq
	RJWGJJIoROXXr9KHPj8NQKTQ/9ZJEcWmJe9jhr7I8FJ6E/+mjpIA/4Rnrxnlj3toI5bNN/v+jzu
	8zAyWnpI9NdQL3RDEcvuamgvv69s7/GQtk5CyMPaqEFcBAgUIsXqsvZS/ePnqFbeFv7RcDdqAxc
	8bjGoo16WTIJTWOIpm8NGkifDt8SuwEEJL7VcSdcWQ1HLmJOoGD+VCbOck3KjWtAk2BCsZDBSQJ
	vQINdrAqsFUVcmVp+JskhMoQbdkPRN+e2opgN4AF/Wcmq6v0KrZnSyZHKh7nEH+D/JlKrMsfN5e
	Qg39DXGhYTwhVlpl6JZrkj2gbdQcuWi36tTlA/kTZcXfNVn4fIwJwB2bh/lsWPozhlOLCaLe2Bj
	CkvX04QYkm8GQf2xD57ae5DNriWs7bZQfI1W1BtGT2c=
X-Received: by 2002:a17:907:9403:b0:c55:5ed1:4583 with SMTP id a640c23a62f3a-c555ed14c42mr77438066b.7.1796598319833;
        Sun, 06 Dec 2026 15:05:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm369946266b.42.2026.12.06.15.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:19 -0800 (PST)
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
Subject: [PATCH nf v2 2/4] selftests: netfilter: nft_flowtable.sh: cover the untagged pvid of a bridge port
Date: Mon,  7 Dec 2026 00:05:14 +0100
Message-ID: <20261206230517.631458-3-julius@bairaktaris.de>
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

Add a case with a vlan filtering bridge: veth0 is the untagged PVID
member of VLAN 10 and the router address is on br0.10. ns1 sends its
frames tagged with VID 10 and receives the replies untagged, like a
switch that tags the frames it hands to the CPU. The flow has to match
the tagged frames, so the forward counters stay below the file size.

Then make veth0 an untagged member of VLAN 20, keeping PVID 10, and move
the address to br0.20. An untagged frame from veth0 belongs to VLAN 10,
so the VLAN 20 flow must not be offloaded and both forward counters see
the whole file.

Both cases run for IPv4 and IPv6.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../selftests/net/netfilter/nft_flowtable.sh  | 132 ++++++++++++++++++
 1 file changed, 132 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/nft_flowtable.sh b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
index 449c518bd947d..22b5a7b888c62 100755
--- a/tools/testing/selftests/net/netfilter/nft_flowtable.sh
+++ b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
@@ -847,10 +847,142 @@ ip -net "$nsr1" addr add dead:1::1/64 dev veth0 nodad
 ip -net "$nsr1" link set up dev veth0
 }
 
+check_counters_slowpath()
+{
+	local what=$1
+
+	local orig repl
+	orig=$(ip netns exec "$nsr1" \
+		nft reset counter inet filter routed_orig | grep packets)
+	repl=$(ip netns exec "$nsr1" \
+		nft reset counter inet filter routed_repl | grep packets)
+
+	local orig_cnt=${orig#*bytes}
+	local repl_cnt=${repl#*bytes}
+
+	local fs
+	fs=$(du -sb "$nsin")
+	local max=${fs%%/*}
+
+	# no flow: the forward hook sees the whole file in both directions.
+	if [ "$orig_cnt" -le "$max" ] || [ "$repl_cnt" -le "$max" ]; then
+		echo "FAIL: $what: counters $orig_cnt/$repl_cnt," \
+		     "expected both above $max" 1>&2
+		ret=1
+		return
+	fi
+
+	echo "PASS: $what"
+}
+
+# Another test:
+# veth0 is the untagged pvid member of VLAN 10 of a vlan filtering bridge,
+# the address is on br0.10.  ns1 sends frames tagged with VID 10 and gets
+# them back untagged, like a switch that tags the frames it hands to the cpu.
+test_bridge_vlan_pvid() {
+local vid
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
+bridge -n "$nsr1" vlan add vid 10 dev veth0 pvid untagged
+
+ip -net "$ns1" addr flush dev eth0
+ip -net "$ns1" link set eth0 master br0
+ip -net "$ns1" link set up dev br0
+ip -net "$ns1" addr add 10.0.1.99/24 dev br0
+ip -net "$ns1" addr add dead:1::99/64 dev br0 nodad
+ip -net "$ns1" route replace default via 10.0.1.1
+ip -net "$ns1" route replace default via dead:1::1
+ip -net "$ns2" route add default via dead:2::1
+
+for vid in 10 20; do
+	bridge -n "$nsr1" vlan add vid $vid dev br0 self
+	ip -net "$nsr1" link add link br0 name br0.$vid type vlan id $vid
+	ip -net "$nsr1" link set up dev br0.$vid
+	ip netns exec "$nsr1" \
+		sysctl net.ipv4.conf.br0/$vid.forwarding=1 > /dev/null
+
+	ip -net "$nsr1" addr add 10.0.1.1/24 dev br0.$vid
+	ip -net "$nsr1" addr add dead:1::1/64 dev br0.$vid nodad
+	bridge -n "$ns1" vlan add vid $vid dev eth0 pvid
+	bridge -n "$ns1" vlan add vid $vid dev br0 pvid untagged self
+
+	ip netns exec "$nsr1" nft reset counters table inet filter >/dev/null
+
+	if [ $vid -eq 20 ]; then
+		# veth0 sends VLAN 20 untagged, but its pvid is VLAN 10: an
+		# untagged frame from veth0 is not in VLAN 20, so no flow.
+		bridge -n "$nsr1" vlan add vid 20 dev veth0 untagged
+
+		if test_tcp_forwarding "$ns1" "$ns2" 1 4 10.0.2.99 12345; then
+			check_counters_slowpath \
+				"bridge vlan untagged, other pvid"
+		else
+			echo "FAIL: bridge vlan untagged, other pvid" 1>&2
+			ret=1
+		fi
+		if test_tcp_forwarding "$ns1" "$ns2" 1 6 \
+				       "[dead:2::99]" 12345; then
+			check_counters_slowpath \
+				"IPv6 bridge vlan untagged, other pvid"
+		else
+			echo "FAIL: IPv6 bridge vlan untagged, other pvid" 1>&2
+			ret=1
+		fi
+		break
+	fi
+
+	if test_tcp_forwarding "$ns1" "$ns2" 1 4 10.0.2.99 12345; then
+		check_counters "bridge vlan pvid, tagged from ns1"
+	else
+		echo "FAIL: flow offload for ns1/ns2 with bridge vlan pvid" 1>&2
+		ip netns exec "$nsr1" nft list ruleset
+		ret=1
+	fi
+	if test_tcp_forwarding "$ns1" "$ns2" 1 6 "[dead:2::99]" 12345; then
+		check_counters "IPv6 bridge vlan pvid, tagged from ns1"
+	else
+		echo "FAIL: IPv6 flow offload for ns1/ns2" \
+		     "with bridge vlan pvid" 1>&2
+		ip netns exec "$nsr1" nft list ruleset
+		ret=1
+	fi
+
+	ip -net "$nsr1" link delete br0.$vid
+	bridge -n "$ns1" vlan del vid $vid dev eth0
+	bridge -n "$ns1" vlan del vid $vid dev br0 self
+done
+
+# restore test topology
+ip -net "$nsr1" link delete br0.20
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
 
+test_bridge_vlan_pvid
+
 KEY_SHA="0x"$(ps -af | sha1sum | cut -d " " -f 1)
 KEY_AES="0x"$(ps -af | md5sum | cut -d " " -f 1)
 SPI1=$RANDOM
-- 
2.53.0

