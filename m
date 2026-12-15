Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.90
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333685;
	b=p2b/BCkMxPzzBqFxE/BxWx3wsTBz4Bqp/giwANVl5fQmtGEorAwy/uPgX1Nh+mwPKPaR
	 /tBXs152NtQSIxnX3HWzy/x9u3rnIFmO83PJM6V4PksLjUaEGULotCKb4WXz3SVBwjW6a
	 zP7Q0cwtSVmgNF8cF7ngJdlIlqo1AT9mkl+xpu0jtNdUAGbf/ZDQyQKWF1+TfAhP1BHWZ
	 ckldl3Pa+Or3wmM4dgozVw0J1x/fY4T0OFOiLdRJjl2hxIIJILhgzGRgjENiTZg5csYKN
	 lTAqgDzSYxLwmFtbGm9hx24EOeXU2E1H52CryMitpar29AQUXmpIkWfatylfs/gLTWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333685;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JtGrSSt6DgZurxXEzZ+v1d7ENRXszykXq7YgC3HW4LA=;
	b=KIBx569nCf2n+oa/mYuiIkpAyFyWYvA7RBrT3PF2I2vkhyUW52OCPJ2uNHtnu6E+22MP
	 S73xeJVUikZGJuV7/ghVBDt+dQTONKOaX8EMn94J1YFreFJlg/3GNatM9xESllYbL/Rlp
	 qxevCY/QB53Wi43GDzfE2bINstZ5fMQhu7ZH8hTiURFbccKAXyqhtytb0zHeblMuCRSwI
	 NL5wRwyMhhpvuqlfCcUAa3wbyxDIdv7wLo6/YIt7EVNP1VxmEFiJEalV/RWF4l8uTa4hH
	 vjZznFXcLofUIqSLIsOlsVwcgRj3L4dufeNl02loqjHfQ/k4rgJM7n76gOARFEwE/JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oA29JvrI;
	arc=none smtp.remote-ip=91.218.175.90
Received: from mta0.migadu.com (out-90.mta0.migadu.com [91.218.175.90])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EAB6606A321
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 11:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EAB6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oA29JvrI
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UszNHEiucSoXcBed1YLt0oW3md2lGKCwa+k9gb53vug=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797333682; v=1; x=1797938482;
 b=oA29JvrIIp93we6ElKpLK0X9pUmoFgxW8LFy2f2eTshFr1+rjg78FVmHUaVmoFPUzPybxdEh
 G1lLaVYnNpHuszxDuK+Ol7vURpWQwIA2ceffvHP+AIvQOmNYk86vPC8mRKLIix0uwF7kyPKVzgp
 U0Dwqq92MLMWcGJP5pAajeu4=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 55ca0ee12d750142;
	Tue, 15 Dec 2026 11:21:22 +0000
X-Mizu-Trace-ID: 55ca0ee12d750142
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
Subject: [RFC PATCH v2 3/3] selftests/acct: cover TGID v18 fields in the retention test
Date: Tue, 15 Dec 2026 11:21:09 +0000
Message-ID: <20261215112109.2101048-4-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215112109.2101048-1-bradley.morgan@linux.dev>
References: <20261215112109.2101048-1-bradley.morgan@linux.dev>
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

The acct Makefile never added the tree headers, so the test built
against the system headers and ac_tgid_tasks wasnt there. Add
KHDR_INCLUDES and TOOLS_INCLUDES like coredump and mm do. Also
clamp the stats memcpy to the attribute length, set the plan
after the skip checks, and poll a bit after join so the exact
counter check doesnt flake on exit accounting timing.

Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 tools/testing/selftests/acct/Makefile         |  2 +
 .../acct/taskstats_fill_stats_tgid.c          | 42 ++++++++++++++-----
 2 files changed, 34 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/acct/Makefile b/tools/testing/selftests/acct/Makefile
index 93a11a28a..edb04bc50 100644
--- a/tools/testing/selftests/acct/Makefile
+++ b/tools/testing/selftests/acct/Makefile
@@ -17,3 +17,5 @@ $(NETLINK_HELPER_PROGS): %: %.c netlink_helper.c netlink_helper.h
 $(addprefix $(OUTPUT)/,$(NETLINK_HELPER_PROGS)): $(OUTPUT)/%: %.c netlink_helper.c netlink_helper.h
 	$(call msg,CC,,$@)
 	$(Q)$(LINK.c) $< netlink_helper.c $(LDLIBS) -o $@
+
+CFLAGS += $(KHDR_INCLUDES) $(TOOLS_INCLUDES)
diff --git a/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c b/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c
index 9a4c1554d..e12a04950 100644
--- a/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c
+++ b/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c
@@ -120,8 +120,11 @@ static int get_taskstats(int fd, int family_id, uint16_t attr_type, uint32_t id,
 				nrem = na->nla_len - NLA_HDRLEN;
 				while (nla_ok(nested, nrem)) {
 					if (nested->nla_type == TASKSTATS_TYPE_STATS) {
-						memcpy(stats, nla_data(nested),
-						       sizeof(*stats));
+						size_t copy_len = nested->nla_len - NLA_HDRLEN;
+
+						if (copy_len > sizeof(*stats))
+							copy_len = sizeof(*stats);
+						memcpy(stats, nla_data(nested), copy_len);
 						return 0;
 					}
 					nested = nla_next(nested, &nrem);
@@ -141,10 +144,13 @@ static uint64_t cpu_total(const struct taskstats *stats)
 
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
@@ -177,7 +183,6 @@ int main(void)
 	int ret;
 
 	ksft_print_header();
-	ksft_set_plan(1);
 
 	if (geteuid())
 		ksft_exit_skip("taskstats_fill_stats_tgid needs root\n");
@@ -192,6 +197,8 @@ int main(void)
 		ksft_exit_skip("taskstats generic netlink family unavailable: %s\n",
 			       strerror(-family_id));
 
+	ksft_set_plan(4);
+
 	/* Create worker thread that burns 200ms of CPU */
 	if (pthread_create(&thread, NULL, worker_thread, &ctx) != 0)
 		ksft_exit_fail_msg("pthread_create failed: %s\n", strerror(errno));
@@ -234,10 +241,17 @@ int main(void)
 	 *   memcpy(signal->stats)   <- includes fill_tgid_exit accumulation
 	 *   + scan live threads      <- only main thread now
 	 */
-	ret = get_taskstats(fd, family_id, TASKSTATS_CMD_ATTR_TGID, tgid, &after);
-	if (ret)
-		ksft_exit_fail_msg("TGID query after exit failed: %s\n",
-				   strerror(-ret));
+	/* Join can win the race with exit accounting, poll a bit. */
+	for (int i = 0; i < 100; i++) {
+		ret = get_taskstats(fd, family_id, TASKSTATS_CMD_ATTR_TGID,
+				    tgid, &after);
+		if (ret)
+			ksft_exit_fail_msg("TGID query after exit failed: %s\n",
+					   strerror(-ret));
+		if (after.ac_tgid_tasks == 2)
+			break;
+		usleep(10000);
+	}
 
 	print_stats("TGID before worker exit", &before);
 	print_stats("TGID after  worker exit", &after);
@@ -251,6 +265,14 @@ int main(void)
 	ksft_test_result(cpu_total(&after) >= cpu_total(&before),
 			 "TGID CPU stats should not regress after thread exit\n");
 
+	/* Two threads ever, so the counter must read 2, dead plus live. */
+	ksft_test_result(after.version >= 18,
+			 "TGID stats should carry version 18\n");
+	ksft_test_result(after.ac_tgid_tasks == 2,
+			 "TGID lifetime task counter should read 2\n");
+	ksft_test_result(after.ac_tgetime > 0,
+			 "TGID group walltime should be set\n");
+
 	close(fd);
 	ksft_finished();
 	return ksft_get_fail_cnt() ? KSFT_FAIL : KSFT_PASS;
-- 
2.43.0

