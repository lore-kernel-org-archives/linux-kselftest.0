Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.64.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235967;
	b=xypMtuLyBNqMGmEQW3H9k1qRpZL1gf2fVM+5VQ1x5og1OScn9qn5ku4Hz2wVDjLtfteQ
	 jngNeQrh66k7LC5BzaBpCx8QRJafPYcDG/MdyPepnrCPtonnQwoufgpLJV5+STxiu3cj1
	 7uOABo63DLhZozq8KpskFetfNf/nWgTxLt8W7ITMRKaR+72LzJimnuExDrtRzwEo9FXR7
	 pNrwQST4Jv66If7eSXFrYnrNPujBfu4q2ss8fvKQwCpn0p5dEVM6P/rNgA4R2eGwfakGA
	 RSJ39OSJlqul2+k4tkvTC85u4/bn8L2/ntlWoIAPo03acrE1PIHx/N1pIgrleKXBaGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235967;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=yrH2a1AC9hy0BgAgfYTvqJ3zER5hdDdhfluxKUO91hc=;
	b=dIGffnVrqnyNSayo1XE3FcKqYvFPKx7Fh5qIr10+sYfUDsz/gKtHAiQw5pOKYiSQdjYi
	 O5RhKY95iT5znq7zLXHAsLAuALf0W9ilD52iTzDKOCaOmDPSiUM1qxp3ugR0rdOtexpcZ
	 xchQ/RTk7hNjs9SQcgL9fYksvFer95Eogq/PCg6181RrDnty/0NHJb30+By11S2tlGe9B
	 oaDPef/JHIj9p5gD8mOAEnq2jAAdV9WTQ/gPFgeFsDFJqLcLnDDxj0mpq57K5fJw6w1Ln
	 QOajbNAbZxEcKzS1w9OAgkqzgfI2p1ZbevjfwzeSyM5dzf6yWqY9I2WFDU/fCFR67bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=za16fxzH;
	arc=none smtp.remote-ip=57.103.64.57
Received: from outbound.pv.icloud.com (pv-2001f-snip4-4.eps.apple.com [57.103.64.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E63606A686
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 18:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90E63606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=za16fxzH
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-6 (Postfix) with ESMTPS id 61A9418007A8;
	Wed, 02 Dec 2026 18:26:03 +0000 (UTC)
X-ICL-RepId: 01a23801-ab86-7aca-bd3f-bcf0b9f4d61d
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1796235966; x=1827771966; bh=yrH2a1AC9hy0BgAgfYTvqJ3zER5hdDdhfluxKUO91hc=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=za16fxzH6ll60ppNaChQoQiQISxoIo7BkHoEJ8mAWT2weoOe3X2TPJ4MdT7uGOuUQsm2QnAvuuupkf3BCpyxiLjxsbFe8Abvwm+b22yiWIK4qUJFG3yqvascPs528sgrEx+B6UuDpqMK4JdorgfeDTUwp83zlxI9ImUfp3iUrSeUv2T+QOlnG4xiNMPzuJ9lPl9+aes8Slm+EBU7c5dAZ506rEseiKI6kMatHBNzgFEAjlSOftQ2+hci+BSG6dE5r27fph/sr8ioj2RXZA3n8wh5fp1pCSGb4Iyc0jm0F/ShVwMoti1FRzv9paQdfQ45u2n8Q5cCjZw7VLCACtWmUA==
mail-alias-created-date: 1621344842221
Received: from DelNac.mail.msk (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-6 (Postfix) with ESMTPSA id E182418000E5;
	Wed, 02 Dec 2026 18:25:59 +0000 (UTC)
From: Vladimir Vdovin <deliran@verdict.gg>
To: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Vladimir Vdovin <deliran@verdict.gg>
Subject: [PATCH net-next v5 2/2] selftests: net: pmtu: Add IPv6 multipath tests
Date: Wed,  2 Dec 2026 21:25:45 +0300
Message-ID: <20261202182545.19656-3-deliran@verdict.gg>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202182545.19656-1-deliran@verdict.gg>
References: <20261202182545.19656-1-deliran@verdict.gg>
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
X-Proofpoint-GUID: kYE8wk4aMY5icL_Q7zMoRTKqGG9Xi4gN
X-Proofpoint-ORIG-GUID: kYE8wk4aMY5icL_Q7zMoRTKqGG9Xi4gN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX8os9DZE2s4Zq
 ToPJ10D1bY0/oYmsBrr/OMqv886B2KjvC3Ill0uZJWgiOVuDCf5EE8E215jx4XHTkZEZ3MEqx+D
 xnf+JILT49ZbopAuVuln5yPKSmU4+ok=
X-Authority-Info-Out: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b1062bd
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=FseGFa0Ubrda8wqeEFuV:22 a=LsmjfFaKHZ60jPCTNvPr:22 a=Yl5iA8-PW_Y7gXrYGfMA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX9OWwAT+W+qTk
 IBYPLRDapkVz3PFENkt2vfJDBegyS5rToDyR/WUL31tnYMXUsh94KIDwOZKI4upF91iiRJrCf+6
 tIefe4Z0rec7PROEE6pdCsaqF/bbFzFWKLGAJX9XZEkWjYEhpttNU+K8PSXB6DkuhgN+2s1+MNE
 nATVFfFqh5PLgD5U1EIxiZ70zKgbF6WS0LMN7sNM6Su8i32x4aWZSV/BAJTX9fCVVTUS+BTxvqf
 frCG8RnIksczPcJN8ZwUDc0aiQ4oFElGwMNDhOhP7NDB2o+d6KOhN7YYKWFmU/rwUTYeHqo/fnj
 Q705x7xOPdK5rckZsWSD+cLeXvn0/o3WUt/muVTZoaER8LnU2LWvuKU37u1vM4=
X-JNJ: AAAAAAABmhHg7Iswbr2+YgzpTRaXK6mm3EKcNy/M61lM4pALXKSN724gKNXiXk/ab9fD0l
 QB1ck/D/rpm5Z+SZgseOCpBqFtSIjG7TmYK8DHUUsMZwU4Z1OjiefNLvIuL54bd6SifT6r
 1pN68PIK3PnlMbIE/j3JjWKZ7JWiNiS6cuKPLEOwQpT+bfFtG5c46a8DPt7yb+Lj4cIkYQ
 rMyaqfegkSFr2HTh1i8j8ADq9xrjr4lRiwXWgyXLAebGYRGZXm3IBd5o2R/ihPjpBaF+gY
 PUVD9dj8tWywac9Oob8uvDXV1MSB4imc0tvcQ6kqlyITIw+OaSeCPI1wWP6kxW7yEAobds
 HB8h4a/3ILbYtQGADck8uMdIJn0C7IoFNJnMp+oHlToOyTMGa7V8KA0dDzssRni9qbLNUz
 GyY2FAp1Eu1VSH8SGnyofUZtSFV6Mp7TETP0/cdlzIYLI7RtlUVNlmQekcuxTrn/2UviWE
 aTFnB23sG3opPIOm1xob2kU3OBFquGbhbGjRKMxwvWtppOGwuXMpqB3EWP9ZJCWFt3VHwA
 uE1lr5UwURHFcoi9p4W3S5TXkQZQYi/1MAmNXM5vYFXW46lkkDicLoDEZp6sChw0pCyqhk
 YT8QeJa7D4H1ptPUZOUMC6TdaCc+EqRYuwTZ52ZUT1WwI2YZzeHkq46lzGKY16qGUh5etO
 TV86HcdHW3yZZlpu/R1TRdQHAgyMgjOW9obnN8VO16LLGQgTdAg8UBO9MxNfg8cWQfePRE
 wgklH9qyrUUYSJjDRYke0Jwc6uJyjqVh0H0qNuUsPMQxYehdqk8Bk1osb8CJ3hI4Q49Mov
 U3Ny5lydE/9Xl2SZCEP9WzWfBBwWrNI6n8Fdc3pfkw==

Share the IPv4 multipath PMTU tests with IPv6. With an MTU of 1500
behind both routers, check that one oversized ping creates a PMTU
exception of 1500 on both paths.

For the asymmetric case, use IPv6 flow labels to send one ping through
each router. R1 reports an MTU of 1400. Only the path through R1 should
cache that value because the link from the host to R2 has an MTU of
1350. R2 then reports an MTU of 1300, which both paths should cache.

Use ICMP datagram sockets for ping. With a raw socket, rawv6_err() can
process the same Packet Too Big a second time. Its lookup can select the
other path and make the test pass without the fix.

Without the preceding fix, both IPv6 tests fail with legacy nexthops and
with nexthop objects.

Signed-off-by: Vladimir Vdovin <deliran@verdict.gg>
---
 tools/testing/selftests/net/pmtu.sh | 253 +++++++++++++++++++++-------
 1 file changed, 194 insertions(+), 59 deletions(-)

diff --git a/tools/testing/selftests/net/pmtu.sh b/tools/testing/selftests/net/pmtu.sh
index a5d602a453c9..9403e87ee608 100755
--- a/tools/testing/selftests/net/pmtu.sh
+++ b/tools/testing/selftests/net/pmtu.sh
@@ -204,12 +204,18 @@
 #	addresses have multipath routes to each other, b_r1 mtu = 1500.
 #	Check that PMTU exceptions are created for both paths.
 #
+# - pmtu_ipv6_mp_exceptions
+#	Same as above but with IPv6
+#
 # - pmtu_ipv4_mp_asym_exceptions
 #	Same topology as pmtu_ipv4_mp_exceptions, with b_r1 mtu = 1400,
 #	a_r2 mtu = 1350 and b_r2 mtu = 1300. Pick a flow through each router
 #	and check that a Fragmentation Needed from R1 creates a PMTU
 #	exception on the path via R1 only, as the path via R2 can't carry
 #	1400, then that a flow through R2 lowers the PMTU of both paths
+#
+# - pmtu_ipv6_mp_asym_exceptions
+#	Same as above but with IPv6
 
 source lib.sh
 
@@ -280,7 +286,9 @@ tests="
 	pmtu_ipv4_route_change		ipv4: PMTU exception w/route replace	1
 	pmtu_ipv6_route_change		ipv6: PMTU exception w/route replace	1
 	pmtu_ipv4_mp_exceptions		ipv4: PMTU multipath nh exceptions	1
-	pmtu_ipv4_mp_asym_exceptions	ipv4: PMTU multipath exceptions, asym MTU	1"
+	pmtu_ipv6_mp_exceptions		ipv6: PMTU multipath nh exceptions	1
+	pmtu_ipv4_mp_asym_exceptions	ipv4: PMTU multipath exceptions, asym MTU	1
+	pmtu_ipv6_mp_asym_exceptions	ipv6: PMTU multipath exceptions, asym MTU	1"
 
 # Addressing and routing for tests with routers: four network segments, with
 # index SEGMENT between 1 and 4, a common prefix (PREFIX4 or PREFIX6) and an
@@ -361,6 +369,9 @@ host4_a_addr="192.168.99.99"
 host4_a_net="192.168.97"
 host4_b_addr="192.168.88.88"
 
+host6_a_addr="fc00:1000::a"
+host6_b_addr="fc00:1001::b"
+
 dummy6_0_prefix="fc00:1000::"
 dummy6_1_prefix="fc00:1001::"
 dummy6_mask="64"
@@ -1003,49 +1014,119 @@ setup_ovs_bridge() {
 }
 
 setup_multipath_new() {
-	# Set up host A with multipath routes to host B host4_b_addr
-	run_cmd ${ns_a} ip addr add ${host4_a_addr} dev lo
-	run_cmd ${ns_a} ip nexthop add id 401 via ${prefix4}.${a_r1}.2 dev veth_A-R1
-	run_cmd ${ns_a} ip nexthop add id 402 via ${prefix4}.${a_r2}.2 dev veth_A-R2
-	run_cmd ${ns_a} ip nexthop add id 403 group 401/402
-	run_cmd ${ns_a} ip route add ${host4_b_addr} src ${host4_a_addr} nhid 403
+	family=${1}
 
-	# Set up host B with multipath routes to host A host4_a_addr
-	run_cmd ${ns_b} ip addr add ${host4_b_addr} dev lo
-	run_cmd ${ns_b} ip nexthop add id 401 via ${prefix4}.${b_r1}.2 dev veth_B-R1
-	run_cmd ${ns_b} ip nexthop add id 402 via ${prefix4}.${b_r2}.2 dev veth_B-R2
-	run_cmd ${ns_b} ip nexthop add id 403 group 401/402
-	run_cmd ${ns_b} ip route add ${host4_a_addr} src ${host4_b_addr} nhid 403
+	if [ ${family} -eq 4 ]; then
+		host_a_addr=${host4_a_addr}
+		host_b_addr=${host4_b_addr}
+		nodad=""
+		nh_a_r1=${prefix4}.${a_r1}.2
+		nh_a_r2=${prefix4}.${a_r2}.2
+		nh_b_r1=${prefix4}.${b_r1}.2
+		nh_b_r2=${prefix4}.${b_r2}.2
+	else
+		host_a_addr=${host6_a_addr}
+		host_b_addr=${host6_b_addr}
+		nodad="nodad"
+		nh_a_r1=${prefix6}:${a_r1}::2
+		nh_a_r2=${prefix6}:${a_r2}::2
+		nh_b_r1=${prefix6}:${b_r1}::2
+		nh_b_r2=${prefix6}:${b_r2}::2
+	fi
+
+	# Set up host A with multipath routes to host B host_b_addr
+	run_cmd ${ns_a} ip addr add ${host_a_addr} dev lo ${nodad}
+	run_cmd ${ns_a} ip nexthop add id ${family}01 via ${nh_a_r1} dev veth_A-R1
+	run_cmd ${ns_a} ip nexthop add id ${family}02 via ${nh_a_r2} dev veth_A-R2
+	run_cmd ${ns_a} ip nexthop add id ${family}03 group ${family}01/${family}02
+	run_cmd ${ns_a} ip route add ${host_b_addr} src ${host_a_addr} nhid ${family}03
+
+	# Set up host B with multipath routes to host A host_a_addr
+	run_cmd ${ns_b} ip addr add ${host_b_addr} dev lo ${nodad}
+	run_cmd ${ns_b} ip nexthop add id ${family}01 via ${nh_b_r1} dev veth_B-R1
+	run_cmd ${ns_b} ip nexthop add id ${family}02 via ${nh_b_r2} dev veth_B-R2
+	run_cmd ${ns_b} ip nexthop add id ${family}03 group ${family}01/${family}02
+	run_cmd ${ns_b} ip route add ${host_a_addr} src ${host_b_addr} nhid ${family}03
 }
 
 setup_multipath_old() {
-	# Set up host A with multipath routes to host B host4_b_addr
-	run_cmd ${ns_a} ip addr add ${host4_a_addr} dev lo
-	run_cmd ${ns_a} ip route add ${host4_b_addr} \
-			src ${host4_a_addr} \
-			nexthop via ${prefix4}.${a_r1}.2 weight 1 \
-			nexthop via ${prefix4}.${a_r2}.2 weight 1
+	family=${1}
+
+	if [ ${family} -eq 4 ]; then
+		host_a_addr=${host4_a_addr}
+		host_b_addr=${host4_b_addr}
+		nodad=""
+		nh_a_r1=${prefix4}.${a_r1}.2
+		nh_a_r2=${prefix4}.${a_r2}.2
+		nh_b_r1=${prefix4}.${b_r1}.2
+		nh_b_r2=${prefix4}.${b_r2}.2
+	else
+		host_a_addr=${host6_a_addr}
+		host_b_addr=${host6_b_addr}
+		nodad="nodad"
+		nh_a_r1=${prefix6}:${a_r1}::2
+		nh_a_r2=${prefix6}:${a_r2}::2
+		nh_b_r1=${prefix6}:${b_r1}::2
+		nh_b_r2=${prefix6}:${b_r2}::2
+	fi
+
+	# Set up host A with multipath routes to host B host_b_addr
+	run_cmd ${ns_a} ip addr add ${host_a_addr} dev lo ${nodad}
+	run_cmd ${ns_a} ip route add ${host_b_addr} \
+			src ${host_a_addr} \
+			nexthop via ${nh_a_r1} weight 1 \
+			nexthop via ${nh_a_r2} weight 1
 
-	# Set up host B with multipath routes to host A host4_a_addr
-	run_cmd ${ns_b} ip addr add ${host4_b_addr} dev lo
-	run_cmd ${ns_b} ip route add ${host4_a_addr} \
-			src ${host4_b_addr} \
-			nexthop via ${prefix4}.${b_r1}.2 weight 1 \
-			nexthop via ${prefix4}.${b_r2}.2 weight 1
+	# Set up host B with multipath routes to host A host_a_addr
+	run_cmd ${ns_b} ip addr add ${host_b_addr} dev lo ${nodad}
+	run_cmd ${ns_b} ip route add ${host_a_addr} \
+			src ${host_b_addr} \
+			nexthop via ${nh_b_r1} weight 1 \
+			nexthop via ${nh_b_r2} weight 1
 }
 
+
 setup_multipath() {
+	family="$1"
+
+	if [ ${family} -eq 4 ]; then
+		host_a_addr=${host4_a_addr}
+		host_b_addr=${host4_b_addr}
+		nh_r1_a=${prefix4}.${a_r1}.1
+		nh_r1_b=${prefix4}.${b_r1}.1
+		nh_r2_a=${prefix4}.${a_r2}.1
+		nh_r2_b=${prefix4}.${b_r2}.1
+	else
+		host_a_addr=${host6_a_addr}
+		host_b_addr=${host6_b_addr}
+		nh_r1_a=${prefix6}:${a_r1}::1
+		nh_r1_b=${prefix6}:${b_r1}::1
+		nh_r2_a=${prefix6}:${a_r2}::1
+		nh_r2_b=${prefix6}:${b_r2}::1
+	fi
+
 	if [ "$USE_NH" = "yes" ]; then
-		setup_multipath_new
+		setup_multipath_new ${family}
 	else
-		setup_multipath_old
+		setup_multipath_old ${family}
 	fi
 
 	# Set up routers with routes to dummies
-	run_cmd ${ns_r1} ip route add ${host4_a_addr} via ${prefix4}.${a_r1}.1
-	run_cmd ${ns_r2} ip route add ${host4_a_addr} via ${prefix4}.${a_r2}.1
-	run_cmd ${ns_r1} ip route add ${host4_b_addr} via ${prefix4}.${b_r1}.1
-	run_cmd ${ns_r2} ip route add ${host4_b_addr} via ${prefix4}.${b_r2}.1
+	run_cmd ${ns_r1} ip route add ${host_a_addr} via ${nh_r1_a}
+	run_cmd ${ns_r2} ip route add ${host_a_addr} via ${nh_r2_a}
+	run_cmd ${ns_r1} ip route add ${host_b_addr} via ${nh_r1_b}
+	run_cmd ${ns_r2} ip route add ${host_b_addr} via ${nh_r2_b}
+
+	# Let ping use ICMPv6 datagram sockets to avoid handling a PTB twice.
+	${ns_a} sysctl -q -w net.ipv4.ping_group_range="0 2147483647"
+}
+
+setup_multipath4() {
+	setup_multipath 4
+}
+
+setup_multipath6() {
+	setup_multipath 6
 }
 
 setup() {
@@ -2386,8 +2467,18 @@ test_pmtu_ipv6_route_change() {
 	test_pmtu_ipvX_route_change 6
 }
 
-test_pmtu_ipv4_mp_exceptions() {
-	setup namespaces routing multipath || return $ksft_skip
+test_pmtu_ipvX_mp_exceptions() {
+	family=${1}
+
+	if [ ${family} -eq 4 ]; then
+		ping=ping
+		dst="${host4_b_addr}"
+	else
+		ping=${ping6}
+		dst="${host6_b_addr}"
+	fi
+
+	setup namespaces routing multipath${family} || return $ksft_skip
 
 	trace "${ns_a}"  veth_A-R1    "${ns_r1}" veth_R1-A \
 	      "${ns_r1}" veth_R1-B    "${ns_b}"  veth_B-R1 \
@@ -2406,44 +2497,69 @@ test_pmtu_ipv4_mp_exceptions() {
 	mtu "${ns_b}"  veth_B-R2 1500
 
 	# Ping and expect two nexthop exceptions for two routes
-	run_cmd ${ns_a} ping -q -M want -i 0.1 -c 1 -s 1800 "${host4_b_addr}"
+	run_cmd ${ns_a} ${ping} -q -M want -i 0.1 -c 1 -s 1800 "${dst}"
 
 	# Check that exceptions have been created with the correct PMTU
-	pmtu_a_R1="$(route_get_dst_pmtu_from_exception "${ns_a}" "${host4_b_addr}" oif veth_A-R1)"
-	pmtu_a_R2="$(route_get_dst_pmtu_from_exception "${ns_a}" "${host4_b_addr}" oif veth_A-R2)"
+	pmtu_a_R1="$(route_get_dst_pmtu_from_exception "${ns_a}" "${dst}" oif veth_A-R1)"
+	pmtu_a_R2="$(route_get_dst_pmtu_from_exception "${ns_a}" "${dst}" oif veth_A-R2)"
 
 	check_pmtu_value "1500" "${pmtu_a_R1}" "exceeding MTU (veth_A-R1)" || return 1
 	check_pmtu_value "1500" "${pmtu_a_R2}" "exceeding MTU (veth_A-R2)" || return 1
 }
 
-# Pick a source address out of ${host4_a_net} for a flow from host A to
-# ${1} through ${2}: the IPv4 multipath hash covers addresses only by
-# default
+test_pmtu_ipv4_mp_exceptions() {
+	test_pmtu_ipvX_mp_exceptions 4
+}
+
+# Pick an IPv4 source address or an IPv6 flow label for a flow from host A
+# to ${2} through ${3}. Both ip and ping take the flow label in hex.
 mp_flow_via() {
-	dst="${1}"
-	oif="${2}"
+	family="${1}"
+	dst="${2}"
+	oif="${3}"
 
 	for i in $(seq 1 32); do
-		flow="${host4_a_net}.${i}"
-		${ns_a} ip route get ${dst} from ${flow} |
+		if [ ${family} -eq 4 ]; then
+			flow="${host4_a_net}.${i}"
+			lookup="from ${flow}"
+		else
+			flow="$(printf "0x%x" ${i})"
+			lookup="from ${host6_a_addr} ipproto 58 flowlabel ${flow}"
+		fi
+		${ns_a} ip route get ${dst} ${lookup} |
 			grep -q " dev ${oif} " && echo "${flow}" && return
 	done
 
 	return 1
 }
 
-test_pmtu_ipv4_mp_asym_exceptions() {
-	setup namespaces routing multipath || return $ksft_skip
+test_pmtu_ipvX_mp_asym_exceptions() {
+	family=${1}
+
+	if [ ${family} -eq 4 ]; then
+		ping=ping
+		dst="${host4_b_addr}"
+	else
+		ping=${ping6}
+		dst="${host6_b_addr}"
+	fi
+
+	setup namespaces routing multipath${family} || return $ksft_skip
 
 	trace "${ns_a}"  veth_A-R1    "${ns_r1}" veth_R1-A \
 	      "${ns_r1}" veth_R1-B    "${ns_b}"  veth_B-R1 \
 	      "${ns_a}"  veth_A-R2    "${ns_r2}" veth_R2-A \
 	      "${ns_r2}" veth_R2-B    "${ns_b}"  veth_B-R2
 
-	# Source addresses for mp_flow_via(), with routes back to them
-	run_cmd ${ns_a} ip route add local ${host4_a_net}.0/24 dev lo
-	run_cmd ${ns_r1} ip route add ${host4_a_net}.0/24 via ${prefix4}.${a_r1}.1
-	run_cmd ${ns_r2} ip route add ${host4_a_net}.0/24 via ${prefix4}.${a_r2}.1
+	if [ ${family} -eq 4 ]; then
+		# Source addresses for mp_flow_via(), with routes back to them
+		run_cmd ${ns_a} ip route add local ${host4_a_net}.0/24 dev lo
+		run_cmd ${ns_r1} ip route add ${host4_a_net}.0/24 via ${prefix4}.${a_r1}.1
+		run_cmd ${ns_r2} ip route add ${host4_a_net}.0/24 via ${prefix4}.${a_r2}.1
+	else
+		${ns_a} ip route get ${dst} ipproto 58 flowlabel 0x1 >/dev/null 2>&1 || {
+			err "  ip route get flowlabel not supported"; return $ksft_skip; }
+	fi
 
 	# Set up initial MTU values: 1400 behind R1, 1350 to R2, 1300 behind R2
 	mtu "${ns_a}"  veth_A-R1 2000
@@ -2456,29 +2572,48 @@ test_pmtu_ipv4_mp_asym_exceptions() {
 	mtu "${ns_r2}" veth_R2-B 1300
 	mtu "${ns_b}"  veth_B-R2 1300
 
-	flow_r1="$(mp_flow_via ${host4_b_addr} veth_A-R1)" || {
+	flow_r1="$(mp_flow_via ${family} ${dst} veth_A-R1)" || {
 		err "  no flow through veth_A-R1 found"; return 1; }
-	flow_r2="$(mp_flow_via ${host4_b_addr} veth_A-R2)" || {
+	flow_r2="$(mp_flow_via ${family} ${dst} veth_A-R2)" || {
 		err "  no flow through veth_A-R2 found"; return 1; }
+	if [ ${family} -eq 4 ]; then
+		ping_r1="${ping} -I ${flow_r1}"
+		ping_r2="${ping} -I ${flow_r2}"
+	else
+		ping_r1="${ping} -I ${host6_a_addr} -F ${flow_r1}"
+		ping_r2="${ping} -I ${host6_a_addr} -F ${flow_r2}"
+	fi
 
-	# A Fragmentation Needed from R1 is cached on the path via R1, not on
-	# the path via R2, whose link can't carry 1400
-	run_cmd ${ns_a} ping -I ${flow_r1} -q -M want -i 0.1 -c 1 -s 1800 "${host4_b_addr}"
+	# The error from R1 is cached on the path via R1, not on the path via
+	# R2, whose link can't carry 1400
+	run_cmd ${ns_a} ${ping_r1} -q -M want -i 0.1 -c 1 -s 1800 "${dst}"
 
-	pmtu_a_R1="$(route_get_dst_pmtu_from_exception "${ns_a}" "${host4_b_addr}" oif veth_A-R1)"
-	pmtu_a_R2="$(route_get_dst_pmtu_from_exception "${ns_a}" "${host4_b_addr}" oif veth_A-R2)"
+	pmtu_a_R1="$(route_get_dst_pmtu_from_exception "${ns_a}" "${dst}" oif veth_A-R1)"
+	pmtu_a_R2="$(route_get_dst_pmtu_from_exception "${ns_a}" "${dst}" oif veth_A-R2)"
 	check_pmtu_value "1400" "${pmtu_a_R1}" "exceeding MTU via R1 (veth_A-R1)" || return 1
 	check_pmtu_value "" "${pmtu_a_R2}" "exceeding MTU via R1 (veth_A-R2)" || return 1
 
 	# The lower MTU behind R2 lowers the PMTU of both paths
-	run_cmd ${ns_a} ping -I ${flow_r2} -q -M want -i 0.1 -c 1 -s 1280 "${host4_b_addr}"
+	run_cmd ${ns_a} ${ping_r2} -q -M want -i 0.1 -c 1 -s 1280 "${dst}"
 
-	pmtu_a_R1="$(route_get_dst_pmtu_from_exception "${ns_a}" "${host4_b_addr}" oif veth_A-R1)"
-	pmtu_a_R2="$(route_get_dst_pmtu_from_exception "${ns_a}" "${host4_b_addr}" oif veth_A-R2)"
+	pmtu_a_R1="$(route_get_dst_pmtu_from_exception "${ns_a}" "${dst}" oif veth_A-R1)"
+	pmtu_a_R2="$(route_get_dst_pmtu_from_exception "${ns_a}" "${dst}" oif veth_A-R2)"
 	check_pmtu_value "1300" "${pmtu_a_R1}" "exceeding MTU via R2 (veth_A-R1)" || return 1
 	check_pmtu_value "1300" "${pmtu_a_R2}" "exceeding MTU via R2 (veth_A-R2)" || return 1
 }
 
+test_pmtu_ipv4_mp_asym_exceptions() {
+	test_pmtu_ipvX_mp_asym_exceptions 4
+}
+
+test_pmtu_ipv6_mp_asym_exceptions() {
+	test_pmtu_ipvX_mp_asym_exceptions 6
+}
+
+test_pmtu_ipv6_mp_exceptions() {
+	test_pmtu_ipvX_mp_exceptions 6
+}
+
 usage() {
 	echo
 	echo "$0 [OPTIONS] [TEST]..."
-- 
2.56.0

