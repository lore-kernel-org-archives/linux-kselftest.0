Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549385;
	b=bWUl7ezAFpZF8M7/WbsztJC1gC4phi2km74Zlfcn5poNwa4KD1av6bahwgq/7LHm+pJs
	 m9zsHTk7TWjYP6pGyRwC3eNE7iA+wTS6q6oWslOWiFoKV0IfuZndO3pDA+KgvsAjh6tW5
	 R018hdOsEFF6WriUavmyCb7ot1ZYtrw30SPDTW0nhebLTCXXHZ867wvvmHLoZYvNhJ7wO
	 O7Fbwo7uHx9NnwIaDpWW2zuvGYtyT7B1dZ5EYuT0Jl/gIZ3Fi8je/LW6tdh5ShnpT5z7Q
	 EfeLZsm1V55LkArORjhVF7kGzyYJltBVxgQOGfpf1NEqjjym/gEh9aD0T9IC4AQdkdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NeIBPV7teczF0XDX7q5VFzAnBP4tfnBhthX4+kstXlQ=;
	b=eliMKhtDBtChdE1SejJSNvAkmjGM3PLWttjVdQ6nzMi0WKR/02GKnB9Xp4pfPb3QP5/G
	 Fpn6Q24wKs98BrTWJVWjHUTuZBwFF0dOAy4bFr3WXIxlhpEMj6k3GUgcunuGfUrb6AixV
	 f2XjvhkicSmmjQOVOksVSdaUaGoVpUicFWkXSj1zdQ/OanD2M4YK+LQDIY7YST0viCaqd
	 V47fHHCIG0kxTwjEUFQbs2VrbyL/uWlLWQoppLfMuuw7N3/c/uFr6F/PVT2D7GMaZVRSJ
	 xuHT0As2a6IELmZHH1kwS0+4EM6VvWgiepVkYjrFFuq8dYd/hfijzk5NcFXjJLb4gkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmArNtrb;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF846606A321
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 09:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF846606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmArNtrb
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921d1820958so48470086d6.1
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 01:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549384; x=1797154184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NeIBPV7teczF0XDX7q5VFzAnBP4tfnBhthX4+kstXlQ=;
        b=lmArNtrbezn2BLcyMnB0WZ/JsCv4yuitTffuGg5UENhDYb8btubicSnk20+1WPzgtZ
         FLZAPHDefszFOGLk+97qHnJ9u3D//V6iC5ZV2pni7nHJMKnT6Qz6WV7BsZYxEpReYfYL
         7D0yTWgQ4nwN7yeb7iMdO/xJEfllhOvILeN8Z2O824YOQxB/WXdpbGa6byo+Wsvc1n3/
         iCm20hJ/Kab2NndPbRsZYyn9dIIfiUEOjGv786El07HgxsZsm6d7HZYb3494tOnFcbmQ
         +JcGm9pogRYjbGbOe37ZTN1RZ6ZAOkiVMvNRBw5BJqKptWxNP07bQ2l9pOg185BMQr2M
         LE/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549384; x=1797154184;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NeIBPV7teczF0XDX7q5VFzAnBP4tfnBhthX4+kstXlQ=;
        b=EWOu0AE4gMSNqBlonaSqPdkizIjeezrafLqlBV9Q1iOCJ97B8yrjsCqC1InBWWbTK1
         TZEGoRhG+q62zUWSlFo1KeHMM5YM1Dgbzm1heBBz5GBzpEgKPwYpDIDTlEGxj8JSUgpR
         nEYUAmpTaGBYUfe2fZFvyKXlLIC6iQ9y8jIZW/wpo5Lnt0xHEamBLHrLk1xm7CqOgOyi
         hYLXWzYhZ/YQjRNlhUP1uf9u9cPxdle3fc0dkLehtr2Jh1sZkn0Iqfjc1Ue7gCnkE+yn
         ZU1CWsAVAurQVZNR3cZLpU+Y0+okP1jLaoLmLLI10sVhzl5vg5QB6ajTDTiYbc87ioE+
         ja+A==
X-Forwarded-Encrypted: i=1; AL+hErGXcdsOsXJCNLWPL/a3LQ7DN3zRxZpSPLmD2zgJjOsnMgLFBz+NoxNnUqRpMXfjJXFm2qgUY8ll0vFD8V+OlUI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq1j1liGGgBqruKVuo9wWu5nFPagvuWq9CvNOHW8O6gy4qYS2n
	XTa4Emydi3UfburjG+goemCYoWXZPzvz/YkUvs7RCFNcoDxzyED0IFEo1J3SSTK/XTB+RA==
X-Gm-Gg: AZFdTZcICXrpAeYymv3fwxCnYXSYIbZljxOmvR0ATuBqjwyJmsa2a2S931WwV1JozFe
	049WnUwkJ8gUTAGimucbO13fqd+ZKqrabhF35wHNuCmP+e5Djc2QWum18qKz+bqgrBqaEUno9xN
	0k1GaqeJDowLvax98mN5+duAiFZArmo5zDZ64zmqWds1+y/JjEsnsLmaF39lqnMXUVz2D4E5Npv
	+tAM+LDpcKRrZGD7iOxWaestOJ7HQP1sC59wOSPGw6D7AkmwjvXmqe1nA/PJyv1i8EbxvlB/Xzs
	CRACEjXWgDOBhy7Vp0zVsXAJUPodrJRfMCBJoESyRq5AWXp7+NsG792rYlXs/GixPeuwD2I3zN8
	VgECFju6NgrVkZWxYB40ZJxIx7NTZcXtexw3jXYwT2Fu2u1wdY8eWrrLYI41grE9lsxofgFo4de
	zQXwKAOcjREzjmwazNp29X5HHQ5VveUtnVeKKCoSj/MLy+KFoGRGb45RChmqkU+Fp6iAeBK3o+r
	E4q6u2gqalATfux8sMZ+fM5Jh9jUyhGmnerIIvPs+jTKzYgEzR6mEdH9Yg4A5igZwpfd3Xr+gXw
	+fRCzs0P4JiS+6UQNggqjeqk7YbP2jVvCebCvTo8y5C6wJZJ/jbHL1hZorJ1yrWKJw8BiyRrfJK
	9x00MuA==
X-Received: by 2002:ad4:5966:0:b0:921:3439:58d4 with SMTP id 6a1803df08f44-921d50a539amr160138096d6.36.1796549383673;
        Sun, 06 Dec 2026 01:29:43 -0800 (PST)
Received: from houminxi ([61.170.180.148])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e271bsm64311586d6.5.2026.12.06.01.29.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:29:42 -0800 (PST)
From: Minxi Hou <houminxi@gmail.com>
To: netdev@vger.kernel.org
Cc: Aaron Conole <aconole@redhat.com>,
	Eelco Chaudron <echaudro@redhat.com>,
	Ilya Maximets <i.maximets@ovn.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	dev@openvswitch.org,
	linux-kselftest@vger.kernel.org,
	Ilya Maximets <i.maximets@redhat.com>
Subject: [PATCH net-next v1 1/1] selftests/net/openvswitch: terminate namespace processes before deletion
Date: Sun,  6 Dec 2026 04:29:27 -0500
Message-ID: <20261206092927.2282478-1-houminxi@gmail.com>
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

ovs_netns_spawn_daemon() records only the PID of the process it starts.
A daemon such as socat with the fork option can leave children behind
when cleanup terminates that PID. Deleting the namespace name does not
terminate the remaining processes, so a live child can keep the network
namespace alive after the test exits.

Send SIGTERM to the processes in each test namespace and use the existing
bounded wait before deleting its name. Keep the sweep before deletion,
while ip netns pids can still find the namespace's processes. Cleanup
remains best effort if a process does not exit within the timeout.

Fixes: 07a9e3975039 ("selftests/net/openvswitch: add SCTP flow key support and test")
Signed-off-by: Minxi Hou <houminxi@gmail.com>

---
Testing: all 19 registered OVS selftest cases passed in a fresh guest
on a reused 7.4.0-rc4-virtme kernel and matching OVS module. The suite
completed in 155.074 seconds. No matching test processes remained
during the 10-second post-suite observation; datapaths and named
namespaces were empty, and the OVS module unloaded.
The userspace sources are from this base plus the patch; the kernel
was not rebuilt from this base.

A controlled real SCTP connection reproduced the cleanup defect:
with only the new cleanup registration withdrawn, a forked listener
child remained alive for 10 seconds. The fixed and restored copies
drained the namespace. Natural withdrawal runs did not reliably
reproduce the original intermittent leak.

AI assistance: Hermes assisted with diagnosis, the cleanup helper,
test execution and this message. The task was to clean up processes
left by the OVS selftests without changing their forwarding tests.

 .../selftests/net/openvswitch/openvswitch.sh       | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/openvswitch/openvswitch.sh b/tools/testing/selftests/net/openvswitch/openvswitch.sh
index 21444657a04049c293ad8b875f89602eeb9218aa..01f1f56608147caeecc3c40614fc4a156cff1e7c 100755
--- a/tools/testing/selftests/net/openvswitch/openvswitch.sh
+++ b/tools/testing/selftests/net/openvswitch/openvswitch.sh
@@ -68,6 +68,24 @@ ovs_wait() {
 	return 1
 }
 
+# Called indirectly by ovs_wait during namespace cleanup.
+# shellcheck disable=SC2329
+ovs_netns_pids_gone() {
+	[ -z "$(ip netns pids "$1" 2>/dev/null)" ]
+}
+
+# Registered as a deferred command by ovs_add_netns_and_veths.
+# shellcheck disable=SC2329
+ovs_cleanup_netns() {
+	local netns=$1
+	local pid
+
+	for pid in $(ip netns pids "$netns" 2>/dev/null); do
+		kill -TERM "$pid" 2>/dev/null || true
+	done
+	ovs_wait ovs_netns_pids_gone "$netns" || true
+}
+
 ovs_base=`pwd`
 sbxs=
 sbx_add () {
@@ -160,10 +178,12 @@ ovs_spawn_daemon() {
 	ovs_netns_spawn_daemon $sbx "_default" $*
 }
 
+# Called by test functions dispatched indirectly by run_test.
+# shellcheck disable=SC2329
 ovs_add_netns_and_veths () {
 	info "Adding netns attached: sbx:$1 dp:$2 {$3, $4, $5}"
 	ovs_sbx "$1" ip netns add "$3" || return 1
-	on_exit "ovs_sbx $1 ip netns del $3"
+	on_exit "ovs_sbx $1 ovs_cleanup_netns $3; ovs_sbx $1 ip netns del $3"
 	ovs_sbx "$1" ip link add "$4" type veth peer name "$5" || return 1
 	on_exit "ovs_sbx $1 ip link del $4 >/dev/null 2>&1"
 	ovs_sbx "$1" ip link set "$4" up || return 1

base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
