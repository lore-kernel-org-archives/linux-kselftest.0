Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=189.12.113.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663357;
	b=yzl6jaCcsPxi9alNcM9ncHKePAIxDH8LjcGj7ZVxgBb1TfFnJRxEa37/bh652fouuLTk
	 2ArbzQ4El2scakSlP8UCxBIFs/Omj3kkarvCilveQCxHKTl+hC+4w+/X5WLgIr1MbVmHT
	 lSvHBPYlqxIbDQPeNqJPrL/bKrhJqI4TborSSDLdhSWu4ywXMg7FSED4bpX898UdUzP2s
	 PZzoTUIVgijKjPRoEN1sP+RYra7qw8yUQlwymMyNEmdbRXtvgnZJ2t3EzW9AjvgIYXaJ0
	 9N4NXMo8blZVs/CEvk7dncYZLM1BcLLAU5U2WrzHHY2ybLzAHEmV7PJ/rf5EWKbMe9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663357;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Last-TLS-Session-Version;
	bh=hnF73cYER+Ni5djFC3buaKNJzm2uAGjVJjcaDuS0LcU=;
	b=bV3MK1aa6Uo49Ca+DCC+lWE0esMjTblxmCFJPpxDnjyAF4pqV7PwsMh0lKe9C7GX9UFs
	 RGUvKLaFr22FtLusjs1VbRGNmuXpR2DMuB3qD/9PRwcapWxv9W+lHpMwbgAgXf1xah8Pd
	 H62d0K84GXS/x0+Uyt/vajphY7gVaL/nN/6co5GhFo8WGB7UfCkFUw7KA3zu+vKXDTd4h
	 SVUZhSMhgaHJWuROJsYJGarJF0RuFJeq4waLdxBrYIRj49EWpfFsVC6s/jcKbDsZnAL92
	 bg4Sw12k/ZUoNg9+9u2RRrImS1EfNzwaxXY0h/jw0zQxKMbzFKiVaOQJGrLhQ8v2oRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marliere.net;
	spf=pass smtp.mailfrom=marliere.net;
	dkim=pass header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=BDJHAljI;
	arc=none smtp.remote-ip=189.12.113.213
Received: from mail.marliere.net (srv2254331.hstgr.cloud [189.12.113.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE7C606A31F;
	Wed, 30 Dec 2026 20:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CE7C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=marliere.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marliere.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=BDJHAljI
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D56ADE34CD;
	Wed, 30 Dec 2026 20:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marliere.net;
	s=dkim; t=1798661480;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=hnF73cYER+Ni5djFC3buaKNJzm2uAGjVJjcaDuS0LcU=;
	b=BDJHAljIfUVkd9A6NUjRQZGm9jprGzli9cgdWrnJV+TiVFqGyhKL3dDU/FJ89PiB4VIt/B
	SxXoQfHy+pjwrMhrgZ7giq9LzGe7jqf918UWkLnUUZaLdNnBPvlYdj9bEg4yGGv+BhoaRJ
	YrK56BT/42C/5q4mhkXgsRAsstE7swgoaTdEZRmdUQcYTlgduY99Elj3ThSjN33rM1HJV8
	C9FXVwCpguEObKwLomUix0cvWfTb0URfh689VqdwpRlsxs/kNshbXjC24xxHnwxGyIumMB
	ZcrCvMcajBIH3OLmUT3MIis6Zj7/iAe9eF3ng1B5oeYt5WX/m3bKuJxlMvVJ2Q==
From: =?utf-8?q?Ricardo_B=2E_Marli=C3=A8re_=28SUSE=29?= <ricardo@marliere.net>
Date: Wed, 30 Dec 2026 17:11:08 -0300
Subject: [PATCH 1/6] selftests: forwarding: [ip6]gre_custom_multipath_hash:
 Use more flows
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-selftests-net-sporadic_fixes-v1-1-9ab985826116@marliere.net>
References: <20261230-selftests-net-sporadic_fixes-v1-0-9ab985826116@marliere.net>
In-Reply-To: <20261230-selftests-net-sporadic_fixes-v1-0-9ab985826116@marliere.net>
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 =?utf-8?q?Ricardo_B=2E_Marli=C3=A8re_=28SUSE=29?= <ricardo@marliere.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798661473; l=11122;
 i=ricardo@marliere.net; h=from:subject:message-id;
 bh=NiYqJN1vbmb+zah4FMLfyxwlcqv2TgI/pbeVmIlexCI=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgguRCc5X8/UX9M40lkMnr//aFGOhce
 x5ezt8MFNUFlqYAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QK3yKhMyMY+kC5tyA/x4inVHlj8rRqc1qwx/nH1RMjWRhUdPy0uPHhIUOgsSuugh533dtU9ktyG
 qK0Xgde2hswc=
X-Developer-Key: i=ricardo@marliere.net; a=openssh;
 fpr=SHA256:pzhe0fJpYLz+3cZ33FFPhIfaUElk9CXPFFXmalIH+1g
X-Last-TLS-Session-Version: TLSv1.3

The balanced custom multipath hash subtests count packets per path, but the
hash is computed per flow, so every packet of a flow takes the same path.
The "Inner source IP" and "Inner destination IP" balanced subtests generate
only 252 flows, so the split between the two paths is a binomial with p =
0.5 and n = 252. Its standard deviation is about 6.3% relative to the mean
path, and the +-20% limit is only about 3.2 sigma away. Since the hash seed
is random per boot, the tests fail sporadically, roughly once per 650 runs:

 TEST: Multipath hash field: Inner source IP (balanced)   [FAIL]
     Expected traffic to be balanced, but it is not

Fix by sending about 1024 flows of 12 packets instead of 252 flows of 50
packets: 1024 for the IPv6 overlay and 1020 for the IPv4 overlay. The total
number of packets stays about the same, the standard deviation drops to
about 3.1% (limit about 6.4 sigma), and the unbalanced subtests are
unaffected since all flows still hash to one path.

For the IPv6 overlay, widen the address ranges to ::2-::401. The test now
creates more neighbour entries, so raise the IPv6 neighbour gc thresholds
from 1024 to 4096. Without this the neighbour table overflows and the
"Inner destination IP (balanced)" subtest fails.

For the IPv4 overlay, widen the source range to 198.51.100.2-198.51.103.253
and the destination range to 203.0.112.2-203.0.115.253. The route at SW1
towards the destination is widened from 203.0.113.0/24 to 203.0.112.0/22.
Sources outside of the subnet of $ol1 are dropped by reverse path
filtering, so disable rp_filter for the IPv4 tests and restore it
afterwards. This is done for both $ol1 and "all", since the kernel applies
the larger of the two values.

Update the topology diagrams to show the new ranges.

Tested by running both scripts 100 times each with a fresh
net.ipv4.fib_multipath_hash_seed per run: no failures, the standard
deviation of the split is 2.8-3.3% in all balanced IP subtests, and no
neighbour table overflow. A seed that reliably failed the IPv4 "Inner
source IP (balanced)" subtest before (7650 / 4951 packets) now passes. This
reduces the probability of a spurious failure, it does not eliminate it.

Signed-off-by: Ricardo B. Marlière (SUSE) <ricardo@marliere.net>
---
 .../net/forwarding/gre_custom_multipath_hash.sh    | 40 +++++++++++++---------
 .../net/forwarding/ip6gre_custom_multipath_hash.sh | 40 +++++++++++++---------
 2 files changed, 46 insertions(+), 34 deletions(-)

diff --git a/tools/testing/selftests/net/forwarding/gre_custom_multipath_hash.sh b/tools/testing/selftests/net/forwarding/gre_custom_multipath_hash.sh
index 19384be4bf6a..cc74db1c0d7a 100755
--- a/tools/testing/selftests/net/forwarding/gre_custom_multipath_hash.sh
+++ b/tools/testing/selftests/net/forwarding/gre_custom_multipath_hash.sh
@@ -10,8 +10,8 @@
 # +--------------------------------+
 # | H1                             |
 # |                     $h1 +      |
-# |   198.51.100.{2-253}/24 |      |
-# |   2001:db8:1::{2-fd}/64 |      |
+# |    198.51.100.2-103.253 |      |
+# |  2001:db8:1::{2-401}/64 |      |
 # +-------------------------|------+
 #                           |
 # +-------------------------|------------------+
@@ -71,8 +71,8 @@
 # +-------------------------|------+
 # |                         |      |
 # |                     $h2 +      |
-# |    203.0.113.{2-253}/24        |
-# |   2001:db8:2::{2-fd}/64     H2 |
+# |     203.0.112.2-115.253        |
+# |  2001:db8:2::{2-401}/64     H2 |
 # +--------------------------------+
 
 ALL_TESTS="
@@ -107,14 +107,14 @@ sw1_create()
 	__simple_if_init g1 v$ol1 192.0.2.1/32
 	ip route add vrf v$ol1 192.0.2.2/32 via 192.0.2.18
 
-	ip route add vrf v$ol1 203.0.113.0/24 dev g1
+	ip route add vrf v$ol1 203.0.112.0/22 dev g1
 	ip -6 route add vrf v$ol1 2001:db8:2::/64 dev g1
 }
 
 sw1_destroy()
 {
 	ip -6 route del vrf v$ol1 2001:db8:2::/64
-	ip route del vrf v$ol1 203.0.113.0/24
+	ip route del vrf v$ol1 203.0.112.0/22
 
 	ip route del vrf v$ol1 192.0.2.2/32
 	__simple_if_fini g1 192.0.2.1/32
@@ -277,15 +277,15 @@ ping_ipv6()
 send_src_ipv4()
 {
 	ip vrf exec v$h1 $MZ $h1 -q -p 64 \
-		-A "198.51.100.2-198.51.100.253" -B 203.0.113.2 \
-		-d $MZ_DELAY -c 50 -t udp "sp=20000,dp=30000"
+		-A "198.51.100.2-198.51.103.253" -B 203.0.113.2 \
+		-d $MZ_DELAY -c 12 -t udp "sp=20000,dp=30000"
 }
 
 send_dst_ipv4()
 {
 	ip vrf exec v$h1 $MZ $h1 -q -p 64 \
-		-A 198.51.100.2 -B "203.0.113.2-203.0.113.253" \
-		-d $MZ_DELAY -c 50 -t udp "sp=20000,dp=30000"
+		-A 198.51.100.2 -B "203.0.112.2-203.0.115.253" \
+		-d $MZ_DELAY -c 12 -t udp "sp=20000,dp=30000"
 }
 
 send_src_udp4()
@@ -305,15 +305,15 @@ send_dst_udp4()
 send_src_ipv6()
 {
 	ip vrf exec v$h1 $MZ -6 $h1 -q -p 64 \
-		-A "2001:db8:1::2-2001:db8:1::fd" -B 2001:db8:2::2 \
-		-d $MZ_DELAY -c 50 -t udp "sp=20000,dp=30000"
+		-A "2001:db8:1::2-2001:db8:1::401" -B 2001:db8:2::2 \
+		-d $MZ_DELAY -c 12 -t udp "sp=20000,dp=30000"
 }
 
 send_dst_ipv6()
 {
 	ip vrf exec v$h1 $MZ -6 $h1 -q -p 64 \
-		-A 2001:db8:1::2 -B "2001:db8:2::2-2001:db8:2::fd" \
-		-d $MZ_DELAY -c 50 -t udp "sp=20000,dp=30000"
+		-A 2001:db8:1::2 -B "2001:db8:2::2-2001:db8:2::401" \
+		-d $MZ_DELAY -c 12 -t udp "sp=20000,dp=30000"
 }
 
 send_flowlabel()
@@ -376,6 +376,10 @@ custom_hash_v4()
 {
 	log_info "Running IPv4 overlay custom multipath hash tests"
 
+	# Spoofed sources outside $ol1's subnet must not fail reverse-path checks.
+	sysctl_set net.ipv4.conf.all.rp_filter 0
+	sysctl_set net.ipv4.conf.$ol1.rp_filter 0
+
 	# Prevent the neighbour table from overflowing, as different neighbour
 	# entries will be created on $ol4 when using different destination IPs.
 	sysctl_set net.ipv4.neigh.default.gc_thresh1 1024
@@ -401,6 +405,8 @@ custom_hash_v4()
 	sysctl_restore net.ipv4.neigh.default.gc_thresh3
 	sysctl_restore net.ipv4.neigh.default.gc_thresh2
 	sysctl_restore net.ipv4.neigh.default.gc_thresh1
+	sysctl_restore net.ipv4.conf.$ol1.rp_filter
+	sysctl_restore net.ipv4.conf.all.rp_filter
 }
 
 custom_hash_v6()
@@ -409,9 +415,9 @@ custom_hash_v6()
 
 	# Prevent the neighbour table from overflowing, as different neighbour
 	# entries will be created on $ol4 when using different destination IPs.
-	sysctl_set net.ipv6.neigh.default.gc_thresh1 1024
-	sysctl_set net.ipv6.neigh.default.gc_thresh2 1024
-	sysctl_set net.ipv6.neigh.default.gc_thresh3 1024
+	sysctl_set net.ipv6.neigh.default.gc_thresh1 4096
+	sysctl_set net.ipv6.neigh.default.gc_thresh2 4096
+	sysctl_set net.ipv6.neigh.default.gc_thresh3 4096
 
 	sysctl_set net.ipv4.fib_multipath_hash_fields 0x0040
 	custom_hash_test "Inner source IP" "balanced" send_src_ipv6
diff --git a/tools/testing/selftests/net/forwarding/ip6gre_custom_multipath_hash.sh b/tools/testing/selftests/net/forwarding/ip6gre_custom_multipath_hash.sh
index d848e82d4a1a..cef160ca40bc 100755
--- a/tools/testing/selftests/net/forwarding/ip6gre_custom_multipath_hash.sh
+++ b/tools/testing/selftests/net/forwarding/ip6gre_custom_multipath_hash.sh
@@ -10,8 +10,8 @@
 # +--------------------------------+
 # | H1                             |
 # |                     $h1 +      |
-# |   198.51.100.{2-253}/24 |      |
-# |   2001:db8:1::{2-fd}/64 |      |
+# |    198.51.100.2-103.253 |      |
+# |  2001:db8:1::{2-401}/64 |      |
 # +-------------------------|------+
 #                           |
 # +-------------------------|-------------------+
@@ -71,8 +71,8 @@
 # +-------------------------|------+
 # |                         |      |
 # |                     $h2 +      |
-# |    203.0.113.{2-253}/24        |
-# |   2001:db8:2::{2-fd}/64     H2 |
+# |     203.0.112.2-115.253        |
+# |  2001:db8:2::{2-401}/64     H2 |
 # +--------------------------------+
 
 ALL_TESTS="
@@ -108,14 +108,14 @@ sw1_create()
 	__simple_if_init g1 v$ol1 2001:db8:3::1/128
 	ip route add vrf v$ol1 2001:db8:3::2/128 via 2001:db8:10::2
 
-	ip route add vrf v$ol1 203.0.113.0/24 dev g1
+	ip route add vrf v$ol1 203.0.112.0/22 dev g1
 	ip -6 route add vrf v$ol1 2001:db8:2::/64 dev g1
 }
 
 sw1_destroy()
 {
 	ip -6 route del vrf v$ol1 2001:db8:2::/64
-	ip route del vrf v$ol1 203.0.113.0/24
+	ip route del vrf v$ol1 203.0.112.0/22
 
 	ip route del vrf v$ol1 2001:db8:3::2/128
 	__simple_if_fini g1 2001:db8:3::1/128
@@ -279,15 +279,15 @@ ping_ipv6()
 send_src_ipv4()
 {
 	ip vrf exec v$h1 $MZ $h1 -q -p 64 \
-		-A "198.51.100.2-198.51.100.253" -B 203.0.113.2 \
-		-d $MZ_DELAY -c 50 -t udp "sp=20000,dp=30000"
+		-A "198.51.100.2-198.51.103.253" -B 203.0.113.2 \
+		-d $MZ_DELAY -c 12 -t udp "sp=20000,dp=30000"
 }
 
 send_dst_ipv4()
 {
 	ip vrf exec v$h1 $MZ $h1 -q -p 64 \
-		-A 198.51.100.2 -B "203.0.113.2-203.0.113.253" \
-		-d $MZ_DELAY -c 50 -t udp "sp=20000,dp=30000"
+		-A 198.51.100.2 -B "203.0.112.2-203.0.115.253" \
+		-d $MZ_DELAY -c 12 -t udp "sp=20000,dp=30000"
 }
 
 send_src_udp4()
@@ -307,15 +307,15 @@ send_dst_udp4()
 send_src_ipv6()
 {
 	ip vrf exec v$h1 $MZ -6 $h1 -q -p 64 \
-		-A "2001:db8:1::2-2001:db8:1::fd" -B 2001:db8:2::2 \
-		-d $MZ_DELAY -c 50 -t udp "sp=20000,dp=30000"
+		-A "2001:db8:1::2-2001:db8:1::401" -B 2001:db8:2::2 \
+		-d $MZ_DELAY -c 12 -t udp "sp=20000,dp=30000"
 }
 
 send_dst_ipv6()
 {
 	ip vrf exec v$h1 $MZ -6 $h1 -q -p 64 \
-		-A 2001:db8:1::2 -B "2001:db8:2::2-2001:db8:2::fd" \
-		-d $MZ_DELAY -c 50 -t udp "sp=20000,dp=30000"
+		-A 2001:db8:1::2 -B "2001:db8:2::2-2001:db8:2::401" \
+		-d $MZ_DELAY -c 12 -t udp "sp=20000,dp=30000"
 }
 
 send_flowlabel()
@@ -378,6 +378,10 @@ custom_hash_v4()
 {
 	log_info "Running IPv4 overlay custom multipath hash tests"
 
+	# Spoofed sources outside $ol1's subnet must not fail reverse-path checks.
+	sysctl_set net.ipv4.conf.all.rp_filter 0
+	sysctl_set net.ipv4.conf.$ol1.rp_filter 0
+
 	# Prevent the neighbour table from overflowing, as different neighbour
 	# entries will be created on $ol4 when using different destination IPs.
 	sysctl_set net.ipv4.neigh.default.gc_thresh1 1024
@@ -403,6 +407,8 @@ custom_hash_v4()
 	sysctl_restore net.ipv4.neigh.default.gc_thresh3
 	sysctl_restore net.ipv4.neigh.default.gc_thresh2
 	sysctl_restore net.ipv4.neigh.default.gc_thresh1
+	sysctl_restore net.ipv4.conf.$ol1.rp_filter
+	sysctl_restore net.ipv4.conf.all.rp_filter
 }
 
 custom_hash_v6()
@@ -411,9 +417,9 @@ custom_hash_v6()
 
 	# Prevent the neighbour table from overflowing, as different neighbour
 	# entries will be created on $ol4 when using different destination IPs.
-	sysctl_set net.ipv6.neigh.default.gc_thresh1 1024
-	sysctl_set net.ipv6.neigh.default.gc_thresh2 1024
-	sysctl_set net.ipv6.neigh.default.gc_thresh3 1024
+	sysctl_set net.ipv6.neigh.default.gc_thresh1 4096
+	sysctl_set net.ipv6.neigh.default.gc_thresh2 4096
+	sysctl_set net.ipv6.neigh.default.gc_thresh3 4096
 
 	sysctl_set net.ipv6.fib_multipath_hash_fields 0x0040
 	custom_hash_test "Inner source IP" "balanced" send_src_ipv6

-- 
2.98.0

