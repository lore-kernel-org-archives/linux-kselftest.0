Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797323826;
	b=pzq5+FIzlBua+pl+lWp7hSwmQAVIvJPcTd5KUiaeJjhVXT6UWE8YElE1b6o5HQ0SrAuy
	 rsK6S+3IqVRwW7EVoFM7MeshDhoDiRgPuIt9nmvKpz86fC01F0zCUwiDTCM5vz+WO6EFd
	 VJw+3T6i9i0vwNupbFk1AHZmPyJms24TxTl6W/kwilTMn934g3goPncMyna8Al2H32R9v
	 ukk7NB63be4SbPYJYB2Jp7Wy5wmyD6X+O5yooy6FsgO1Citv/mjTKLUhK+xNQkJawKSt9
	 NFn1LTxu3MsTgrVL9Io/XtHJofr2YqPoXOvL1iNZTyMvhUJpzw1RnbYOhoqLwbwdKTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323826;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iTXRsNtEoT8YwSmSE4WgOlVoVc10CH4M5+R/hh3zmoo=;
	b=zR9QJEscequKCcm7+aTR/eGyTcXbwWG00ZKv+Zea+J/DjAzACUfzK1Hj9+Mp+MAGSCJ6
	 sQT1NEbiQkqmdJBoatNsTx3tshrl6xRRWWVnCtklGB+SDgVg7M9aXdFKLn2CCPrEJV7I5
	 P+N4JZ+kZ/AfnNvGcwTMMsaz9buW480hC4GVDJCowJ0P6nxp6nLQMP999m/0gKmD444eV
	 gHUZ3ke5bqMeh7azvRroUaSY2xKQFioTtbwkucxq2hpP3UrZ5HUZ45twAl32bF2JV8nzf
	 pghhoF5Gtodt+IOaH7OaTSu5b73trw2IwaZgTfVf5pmpTz2pg/74XAjBwtp5gEnBe8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OS8tRSy5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958A6606A31D;
	Tue, 15 Dec 2026 08:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OS8tRSy5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797323826;
	b=WJMBwYCUitMx6EYKOvbwcmwVzyl+UWLxuHm2pmdztlDPlxzP5V5v5+MCdsg0/02oFexG
	 2WKuy8C0lnGHvHoR16VNM2cuhu5gHFEwqq9xJZKhWE4KSE/EqIYPjl9xH8d+MSTFtJAad
	 A3rzXLPRpcD2d7AamDCD250g//EvnfK8x1IpTDLZc7AJRy79i+vs2VQCrCK3R6Y5cxrDg
	 sU5c7NZqe/1Z2/mQlUQGnPVME8fbRNlonJ9o1WRevRSCmeChxZhOphn+9krCv0X5gBvyM
	 3ixkUISLMXInf1ySt6K6tcNx77ZpFsOG78n0zsDNNb2WkJukHKSj3vE2sJzvwa0zUaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797323826;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iTXRsNtEoT8YwSmSE4WgOlVoVc10CH4M5+R/hh3zmoo=;
	b=mC024cMiZxx6ABPg7OBA8Ol/fbJbbctUzVf5x/cJXTm/BGyXLOzhMzM+wV1wkoPg4IJk
	 FBQL6ZVL3G2x8hIV1NDe4MaS6eIRjWeRWtNwRz9yd6RKYIBKVDKZeM5B04lJL8BDBzQuA
	 kKLu7nh5/1IuXpJMhH6v1UYDnutU0kmDK6ShPh7BRh85lcH0DiwzGK6xH0eRRfMqHYdAc
	 cjT++plAqc7o0aOgYpE9l3I+4DjsTMgNRpnxK3iaorfPeZA+Kuuz91UEaYYcyiG3CFkJ9
	 W1z2Godv06u6J6jdt0auuUIFG3+SjQ4Kb+NP4mi6ELrQXDl8oF7aD/9zEzw/fWMhEKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 39D2C1F01565;
	Tue, 15 Dec 2026 08:37:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323826;
	bh=iTXRsNtEoT8YwSmSE4WgOlVoVc10CH4M5+R/hh3zmoo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OS8tRSy5mG1xqXzEchsvezc2y7gc963VjwTg31iq+6U2b7D4bDYm1a1FjYux2xzmC
	 VnlZLgG5lywZmBEMxDVo90kZ9C04oVBl0TgPZvPVOCTLEt20Yjkg+s0BVh4/j7gYX5
	 hJHmXqoqzyc7+OolkAcfYyY63LuG9sugJXWM8I0U/bG5IcMthwEEuVtegRTSLTkOol
	 T6MJdAfZ5OwgyHEnEBNWbVCTSblB+1fhPiXCZ4zROovREg+OPbxPYHp9HDWIq1iSEo
	 i0PbTZeiu8Nkuu1mToEFhoTE1Ekdb0yPApPNd5g/CZVwN4q0YbPGVXk562fN81cnwu
	 JwMjcm17yKD2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 907DB5403A;
	Tue, 15 Dec 2026 08:37:04 +0000 (UTC)
From: Prateekshit Jaiswal via B4 Relay <devnull+prateekshitjaiswal73.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:06:56 +0530
Subject: [PATCH net] selftest: af_unix: Fix race in so_peek_off
 two_chunks_overlap_blocking.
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
Message-Id: <20261215-af_unix-peek-off-race-v1-1-5d14e02dbf74@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MWwqDMBBG4a3IPDtgpl5KtyJFgvmjgxAlsSKIe
 2/w8Xs456KEqEj0KS6KODTpGjJMWdA42zCB1WWTVNIaMQ1bP/yCnrwBC6/ec7QjWLp3/ZKmap1
 zlNstwuv5fHsK2Ol733/LsJXvbAAAAA==
X-Change-ID: 20261215-af_unix-peek-off-race-278432506ddd
To: Kuniyuki Iwashima <kuniyu@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Prateekshit Jaiswal <prateekshitjaiswal73@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797323823; l=3827;
 i=prateekshitjaiswal73@gmail.com; s=20261107; h=from:subject:message-id;
 bh=d5hlNe07bzalcZzG+Vwwt6N3dfDq5DBy9xZeAUy2fGg=;
 b=lNXjGXrTjhqolnoDVgABXIXJMX9MYhwNNyouHXMVQjMXaCl/f3HEgv1fBEKae6lUM993h5HG2
 WFOk42Q/2PHAKqPmOtBp3wphVIobBAxiKiCdYyN6AX0a2VQ4mdfycGO
X-Developer-Key: i=prateekshitjaiswal73@gmail.com; a=ed25519;
 pk=Z9QqjsqOUk3AvD5zQ8B+Kufufuvk9wEO7eT9m1nMJdo=
X-Endpoint-Received: by B4 Relay for
 prateekshitjaiswal73@gmail.com/20261107 with auth_id=1445
X-Original-From: Prateekshit Jaiswal <prateekshitjaiswal73@gmail.com>
Reply-To: prateekshitjaiswal73@gmail.com
Content-Transfer-Encoding: 7bit

From: Prateekshit Jaiswal <prateekshitjaiswal73@gmail.com>

two_chunks_overlap_blocking fails intermittently in netdev CI
(about 7% of vmksft-net runs):

  so_peek_off.c:197:two_chunks_overlap_blocking:Expected 'aa' == 'aabbbb'.

The test forks a child to send "bbbb" after 1 ms, then peeks the
remaining "aa" of the first chunk. usleep() does not order the
two processes: if the parent is delayed by more than 1 ms, the
child's send lands first. SOCK_STREAM has no message boundary
and fills the peek buffer from whatever is already queued, so
the remaining "aa" peek returns "aabbbb". SOCK_DGRAM and
SOCK_SEQPACKET stop at the skb boundary and are not affected.

Move the remaining "aa" peek and the SO_PEEK_OFF check before
the second fork. The child then cannot exist until that peek has
returned, so "bbbb" cannot already be queued. The later "bbbb"
peek still exercises the blocking path: SO_PEEK_OFF is already 4,
at the end of the first skb, so recv normally has to wait for the
child's send.

A kernel that wrongly waited at the "aa" peek would now stall
up to the 5 s SO_RCVTIMEO instead of failing, because nothing
sends more data until that peek returns.

The failure was observed in netdev CI. It was confirmed on an
unmodified test under cgroup CPU throttling (cpu.max 1000/100000),
which produced 6/100 stream failures. Inserting usleep(2000)
before the racy peek (a modification of the test) made the stream
variant fail every time.

After the fix, the throttled loop is 0/100, the same injected
delay at the old window and after the second fork is 0/30 on
every variant, and the full so_peek_off run is 15/15.

The problem was found with the help of an AI coding assistant
(Claude Code); I wrote the change and have reviewed and
tested the result.

Fixes: e1bb28bf13f4 ("selftest: af_unix: Add test for SO_PEEK_OFF.")
Signed-off-by: Prateekshit Jaiswal <prateekshitjaiswal73@gmail.com>
---
Reproducer for the unmodified test (the stream variant failed 2 to 6
of 100 runs here, depending on the run; needs root for the cgroup):

  gcc -O2 -D_GNU_SOURCE -I tools/testing/selftests -o so_peek_off \
      tools/testing/selftests/net/af_unix/so_peek_off.c
  mkdir /sys/fs/cgroup/spo
  echo +cpu > /sys/fs/cgroup/cgroup.subtree_control
  echo "1000 100000" > /sys/fs/cgroup/spo/cpu.max
  echo $$ > /sys/fs/cgroup/spo/cgroup.procs
  for i in $(seq 100); do
      ./so_peek_off -r so_peek_off.stream.two_chunks_overlap_blocking \
          >/dev/null 2>&1 || echo fail
  done | wc -l

Ordinary CPU contention (busy loops pinned to the same CPU) did not
reproduce it; the throttling stalls the process the way an overloaded
CI VM does.
---
 tools/testing/selftests/net/af_unix/so_peek_off.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/net/af_unix/so_peek_off.c b/tools/testing/selftests/net/af_unix/so_peek_off.c
index f6466a717f49..bb8048bc53c3 100644
--- a/tools/testing/selftests/net/af_unix/so_peek_off.c
+++ b/tools/testing/selftests/net/af_unix/so_peek_off.c
@@ -188,15 +188,15 @@ TEST_F(so_peek_off, two_chunks_overlap_blocking)
 	recveq(self->fd[1], "aa", 2, MSG_PEEK);
 	peekoffeq(self->fd[1], 2);
 
+	/* Even SOCK_STREAM does not wait if at least one byte is read. */
+	recveq(self->fd[1], "aa", 100, MSG_PEEK);
+	peekoffeq(self->fd[1], 4);
+
 	async {
 		usleep(1000);
 		sendeq(self->fd[0], "bbbb", 0);
 	}
 
-	/* Even SOCK_STREAM does not wait if at least one byte is read. */
-	recveq(self->fd[1], "aa", 100, MSG_PEEK);
-	peekoffeq(self->fd[1], 4);
-
 	recveq(self->fd[1], "bbbb", 100, MSG_PEEK);
 	peekoffeq(self->fd[1], 8);
 

---
base-commit: ef3e21c61baa74e39a49b75318bd4541562ec43f
change-id: 20261215-af_unix-peek-off-race-278432506ddd

Best regards,
-- 
Prateekshit Jaiswal <prateekshitjaiswal73@gmail.com>


