Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148541;
	b=pjKejvO/ssTeOL+4XfNaqoA5xUeiZfqDJQLINwCemgH6DiMz/tHXo/5emQwbW7Vc6uZy
	 PtDqou8aDfCv7NK0YZwIR5kCB5SrcdSpdCan/yKiRqlu+TOcUoZKKF78mxYrZvq4f7RgK
	 4gsEPL/17ZFm4p7HSsiMp2nWpTn6tqLRvDEM+4zPCGYe4IDMUw/gfViU3qBPdTD0Hbot5
	 HPFyPMu1++Sgqga4lGMaM29M5cgyLyZJNJbhwDP7XW5PsIvSBSScXIHbpPY1U+EJ6FCaD
	 teS1fqm/HLo4xXQCqnBfrczjQXnxbGWQPzMdFVGIDEQyFs8f8g2H/5kGFAFXIgjZMRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148541;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GGIMk+21la5czzcWYdwY9tKXSxPm2C+Ye19938o0MLA=;
	b=EfNpCdayaiuW37t/ip+Ehdy2XCuDoqbX2JRhRJNhx3R7p8LpQPJk95Gya+HASUWNc2+m
	 mf0vLT4LNfuRla41sS0Tc0fTqMpTFSRifkp/RwVwd4rEf2wIH/s40dJADJASmaYKIJQsz
	 RN6HVLwsUB4KqFSro9wSsLFwKRuMmrQOZXKSCWiD2XrT7QV+0JCsbrYMuPMGczqKho7NU
	 r1MKTy0IxXLE2l9FRKoFFKgvYzbl+FQnRqpKqPlRUaZhtfH3l8py9wi+xUTOiZcdEk3V+
	 s6jmhqsuKSzri6vzVfm+m4y18pCzqGzVnIpCmmUegWkHY2hG26FQkYja5ySDfPDUQqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ec6mll1W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3329B606A332;
	Tue,  1 Dec 2026 18:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ec6mll1W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0DB21F0089C;
	Tue,  1 Dec 2026 18:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148540;
	bh=GGIMk+21la5czzcWYdwY9tKXSxPm2C+Ye19938o0MLA=;
	h=From:To:Cc:Subject:Date;
	b=Ec6mll1WmqfcvBjGh/bvwUCId6D0AH6zRFKqliKntlOmh7ORaP4Jf0OZqgauv0zhz
	 tw8FUd5By8rDgocW/H3NJI6P/5U5jBLSLSvXMNGGu1c1eQjzgQB1SXQLVzlMaxceNq
	 LX6sSON7exITWtdQvYZDojPBwz43xNjLJVu2g3Wgz5dqTrgazLGgdKMYrSAaT4IWFt
	 pbtFZN+BAKVHiqF2U+aXGGsEprh/JOBefZea/hdHmlL7d6vf3M33diDUdVZb+f0Ymy
	 OHfGXA5aap4wYpmLJdIdM/gJ5EZtUsi4uRV9mZ4tXBGkE5+YneAOVVMSEu1tQWObpJ
	 HLKUr19bVAPnA==
From: Sasha Levin <sashal@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Yiyang Chen <cyyzero16@gmail.com>,
	Balbir Singh <balbirs@nvidia.com>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nathan Chancellor <nathan@kernel.org>,
	llvm@lists.linux.dev
Subject: [PATCH] selftests/acct: Make the busy loop sink volatile
Date: Tue,  1 Dec 2026 13:08:50 -0500
Message-ID: <20261201180855.740952-2-sashal@kernel.org>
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

burn_cpu_for_ns() stores the result of its busy loop in busy_sink, which
nothing reads. clang 23 warns about that:

  taskstats_fill_stats_tgid.c:31:22: warning: variable 'busy_sink' set but not used [-Wunused-but-set-global]

Make busy_sink volatile, so that the store has to happen.

Fixes: 20e4b31f8e83 ("selftests/acct: add taskstats TGID retention test")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/testing/selftests/acct/taskstats_fill_stats_tgid.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c b/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c
index 9a4c1554dee36..cd43b18c9a948 100644
--- a/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c
+++ b/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c
@@ -28,7 +28,7 @@ struct worker_ctx {
 	bool release;
 };
 
-static unsigned long busy_sink;
+static volatile unsigned long busy_sink;
 
 static uint64_t timespec_diff_ns(const struct timespec *start,
 				 const struct timespec *end)
-- 
2.53.0

