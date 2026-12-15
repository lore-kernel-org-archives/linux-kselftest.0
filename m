Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333675;
	b=R7TNfd2X9FlThNxcCfbd/Kb/6+Ql3zvzY4tfRf6cjMGhwzYg2dpdSiL40pdQlUQKPAjt
	 nXIwsfSBDjkAbiv7xkOSoYin1z4gDOemwwXS3kEbozo7DY3cGABp9tc2V61K0LOJNiBpO
	 oZdoJvwaZVeLKzy7i/5u0ttwAUCKXLLnSmpeFN30V8feVS6DAeWTmw29W/f+qYa8v8T2u
	 W+xH5eLa8L0GId/Yg3LbbdhlKcXQWjCavAlTiODtVPY66aRl/7hN58DQePzyLOpaqfD1k
	 VG+Ny21pwOOgqn1kxkVwSc9/pLnavAIeFqS9a9nuPUlkE0gPdRhqphHbU1qdUCH0jAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333675;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fPm8A5Gw4cwSY45Hhpv7qy4IIhN+HxNCq4bD2TRj5Zc=;
	b=BIgdpBubEjemumBc8CV9crIJ8qEMnxHkWRqMerRVHdRCU5doXedqO1RtufO9agJ4YeKu
	 ssOeZJH8Up0p76HKajoJrOxM9vnaOuDIAznmEgCE9QqSE/syG8C7CxAB92Y88iRGSd9UC
	 w2WHBjbfIigVpF7V9ic0S4AhnzmmljrMjXiIpYQkzaoPiAQyW+HUHodNasyG31mE+sQ4g
	 8gSP/yNDmNtHeidBfIGvkmzmPZzZ1vxMDmiBDYi68ns4cOy/KlTT1Q/mFRc+TwUaTO7ku
	 JVCyLuk9ANvGb8CN+6mxHX2Bj31UHFvFtA0AY/dmma/xkNFVe83QzawopfotiOObVjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r7MKmNF4;
	arc=none smtp.remote-ip=95.215.58.12
Received: from mta1.migadu.com (out-12.mta1.migadu.com [95.215.58.12])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A487606A681
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 11:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A487606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r7MKmNF4
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FU9japItzURIOH5Xu9AAqs5AXaBl6drDlDfPRHCoFXU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797333671; v=1; x=1797938471;
 b=r7MKmNF4XSsGY5pcBwiqt5lMhphQ1vdAL7+at5hGY0zx7TsYtBHYTACqzS5CGjeANdmymTQd
 Obs5lU7xTD1GRPQICmTwDnrbRqOd2OOeZGYGNHs/EXzLy8anjiEpCmfM+zpE97X/3BdewF8mqHL
 m9c4h2hyI87TByDuhO9H6nA8=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 04c9716dcc03a873;
	Tue, 15 Dec 2026 11:21:11 +0000
X-Mizu-Trace-ID: 04c9716dcc03a873
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Balbir Singh <balbirs@nvidia.com>,
	Balbir Singh <bsingharora@gmail.com>,
	Oleg Nesterov <oleg@redhat.com>,
	Yiyang Chen <cyyzero16@gmail.com>,
	"Dr . Thomas Orgis" <thomas.orgis@uni-hamburg.de>,
	Shuah Khan <shuah@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH v2 0/3] taskstats: complete TGID accounting and a lifetime task counter, v18
Date: Tue, 15 Dec 2026 11:21:06 +0000
Message-ID: <20261215112109.2101048-1-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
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

akpm, Balbir, Yiyang,

V2, accounting for the review on V1.

Balbir asked how threads that already exited the group get
accounted in the remaining _tgid fields. Dead threads are counted
once at exit into signal stats, live threads are added on query
into a copy, the live scan is never written back. So nothing is
counted twice and nothing dead goes missing, same shape as the
CPU fields already there. Counter is threads ever created, not
threads exited, thats the number Thomas asked for. Hiwater is a
max across the group, coremem, virtmem and the IO stats are sums,
group walltime in ac_tgetime is set from the leader, not summed.

Yiyang and sashiko both flagged the mm reads in V1. Every thread
shares one mm, so sampling hiwater and exe per thread under
siglock was wrong twice over, it bounces mm_users for the same
numbers and get_task_mm() takes alloc_lock with IRQs off,
mmput() can sleep in there. V2 samples once per group outside
the lock. Query path picks one live thread, drops the sighand
lock, samples that. Exit path samples the exiting thread before
siglock, taskstats runs before exit_mm() so the mm is still
there. A failed sample leaves the stored exe alone, V1 could
clobber it with zeroes when the leader was already going away.

Selftest fixes too, Makefile header includes folded in so it
builds against the tree headers, memcpy clamped to the attribute
length, plan set after the skip checks, counter check polls
after join instead of flaking on exit timing.

Identity fields still left out on purpose, ac_uid, ac_gid,
ac_pid, ac_ppid, ac_comm, ac_btime. If you want any of those in
the TGID record too, say so and I will add them.

Bradley Morgan (3):
  taskstats: add TGID lifetime task counter, version 18
  taskstats: fill missing fields in TGID accounting
  selftests/acct: cover TGID v18 fields in the retention test

 include/linux/tsacct_kern.h                   |  3 +
 include/uapi/linux/taskstats.h                |  5 +-
 kernel/taskstats.c                            | 92 ++++++++++++++++++-
 kernel/tsacct.c                               | 23 +++++
 tools/include/uapi/linux/taskstats.h          |  5 +-
 tools/testing/selftests/acct/Makefile         |  2 +
 .../acct/taskstats_fill_stats_tgid.c          | 42 +++++++--
 7 files changed, 158 insertions(+), 14 deletions(-)

---
Thanks!

-- 
2.43.0

