Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833476;
	b=mVEeGyV3rCmyFnRPg8sr4Na/Jirr7rA+bx488z0lYPdU8LasXIXcuWHJkkgx9OaGhUiB
	 +TI1AuGoFRp4oVi7J/yc9FCRALwkPk6cmxZxFHOBqFrLE3hHwVwTYcIVTHQuXd1YaRxYB
	 apaydZeAniETTMGjjcjfcUqlo1ycar3YvtJZwuOybNDxZic86mjNaPmJXxHUOn4fGBfDT
	 lesmwORGdL1bIocC4VwVzHfkYMcqOsOdo9H9hXCe7Tb3d+EMcuIML2EJDjHUd35N0Vc6Y
	 9bcdsNGRcX8jgepPaMGrCwvMzM1m/ETNeH7bxwt4fJd3wuPEiTgDRTzd4vQuY6VHXGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833476;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8ch9vboG0aPGsj9+7UQlPoEY2//FBCiF8ZAqDi2HxOY=;
	b=KrN9pSFE0MDdY1rxBfLeI5c021rF16IrLo9AuTKVLakwO+EZH7V98LM3u6by12BzD4BW
	 gR1Ci6EPfpkJppYGWf+3NXOkELYiUkjvIVp93IjJ9WFutGHxpSUzqugX/hUNXq8HDGgC9
	 WkEO1Hm3s2dSMw5IDIRy01MbIkG9kMNuoEN3MbWyHXTIDYTabQof9WP2uUtUNXzwcAKx8
	 ftxusD99QYkQyLQwNgt2i3QLrVjDOse4ZVPwCBFGJLKKZ/vgMrDD//BlZaGnfwlzdHumg
	 c0kDCWgqKDPNvi4oG6/ypj7PV6g4YGyPmxkpAAvaajiIrlsEk6J04SLu30IL4yZRoCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W5Nk+RWC;
	arc=none smtp.remote-ip=95.215.58.179
Received: from mta1.migadu.com (out-179.mta1.migadu.com [95.215.58.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A5D606A68E
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 16:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A5D606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W5Nk+RWC
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MQXRenMIiFP1hbA7S6WB05NK8C0y8bqPQH/LxWjcLrw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796833473; v=1; x=1797438273;
 b=W5Nk+RWCfn2h1lwsxnN7Iuqdh5Hj07VG2tTsTcskt54chkaG2VkOhxdByjxw5+2HFvG1WFLP
 DN6pGTgA1oQkzh43CrCasEYQRpawZJAUJEjOPAlAeEixYfTqNHis56cz0jpXO9jjtmp9vIbq3wk
 qA0jPKpAVJz3YYFacSCY9c9k=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 723b30addb4e318f;
	Wed, 09 Dec 2026 16:24:33 +0000
X-Mizu-Trace-ID: 723b30addb4e318f
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: akpm@linux-foundation.org
Cc: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	balbirs@nvidia.com,
	bsingharora@gmail.com,
	oleg@redhat.com,
	cyyzero16@gmail.com,
	thomas.orgis@uni-hamburg.de,
	shuah@kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH 3/3] selftests/acct: cover TGID v18 fields in the retention test
Date: Wed,  9 Dec 2026 16:24:23 +0000
Message-ID: <20261209162423.843454-4-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209162423.843454-1-bradley.morgan@linux.dev>
References: <20261209162423.843454-1-bradley.morgan@linux.dev>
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

The retention test only checks that the TGID CPU total does not
regress after a thread exits. That is fine for what it covers,
but it says nothing about the new v18 fields, so a kernel that
never fills them would still pass it, which wouldnt be good.

Extend it to pin those fields down, say, version, counter, and
group walltime. The group in the test has two threads ever, main
and worker, so after the worker exits the lifetime counter must
read 2, dead plus live, neither one counted twice. The version
must read 18 or newer, and the group walltime must be set. The
existing CPU check stays as the first test, easy? right?

Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 tools/testing/selftests/acct/taskstats_fill_stats_tgid.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c b/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c
index 000000000000..000000000000 100644
--- a/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c
+++ b/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c
@@ -133,10 +133,13 @@ static uint64_t cpu_total(const struct taskstats *stats)
 
 static void print_stats(const char *label, const struct taskstats *stats)
 {
-	ksft_print_msg("%s: cpu_total=%llu nvcsw=%llu nivcsw=%llu\n",
-		       label, (unsigned long long)cpu_total(stats),
+	ksft_print_msg("%s: version=%u cpu_total=%llu nvcsw=%llu nivcsw=%llu tasks=%llu tgetime=%llu\n",
+		       label, stats->version,
+		       (unsigned long long)cpu_total(stats),
 		       (unsigned long long)stats->nvcsw,
-		       (unsigned long long)stats->nivcsw);
+		       (unsigned long long)stats->nivcsw,
+		       (unsigned long long)stats->ac_tgid_tasks,
+		       (unsigned long long)stats->ac_tgetime);
 }
 
 static void *worker_thread(void *arg)
@@ -176,7 +179,7 @@ int main(void)
 	int ret;
 
 	ksft_print_header();
-	ksft_set_plan(1);
+	ksft_set_plan(4);
 
 	if (geteuid())
 		ksft_exit_skip("taskstats_fill_stats_tgid needs root\n");
@@ -244,10 +247,18 @@ int main(void)
 	 * If the kernel correctly retained its contribution via
 	 * fill_tgid_exit(), then the TGID CPU total after exit must be at
 	 * least as large as the TGID CPU total before exit.
 	 */
 	ksft_test_result(cpu_total(&after) >= cpu_total(&before),
 			 "TGID CPU stats should not regress after thread exit\n");
+
+	/* Two threads ever, so the counter must read 2, dead plus live. */
+	ksft_test_result(after.version >= 18,
+			 "TGID stats should carry version 18\n");
+	ksft_test_result(after.ac_tgid_tasks == 2,
+			 "TGID lifetime task counter should read 2\n");
+	ksft_test_result(after.ac_tgetime > 0,
+			 "TGID group walltime should be set\n");
 
 	close(fd);
 	ksft_finished();
 	return ksft_get_fail_cnt() ? KSFT_FAIL : KSFT_PASS;
-- 
2.43.0
