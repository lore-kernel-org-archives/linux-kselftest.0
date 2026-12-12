Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.64.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053235;
	b=tr9emkHLxumVlMabuDrTi8XlDtnBARurPROLD7mGcjXmm1wh3dOA/xehWPSyeQzg9D01
	 73EkYpKaurdnYVY1tnXwv22pceD9ZHMZwnMH1IEC9Ahbzek+ITbZezyvwIjNeW2O2dS6H
	 WHvinMqY5ukxg4FHQ/RuI9frm3tF3e/c6bZCarsSFOGRjR1S5YFEbfMddD0sPM6l0IH/W
	 88KIyGOv/l+X9MoVTZe5nFkH0OUMGfIyRCNgcxAb/YCJwHulwtuHyuDxrxds/iFxUT1m3
	 T6JKsufIkqoLUZ86bSjxiVjJSxBvF78jdeAqOH0pBR4EdttmAzjq8e9bId9FLVLvlIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053235;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-JNJ:X-Apple-Category-Label;
	bh=0VmR8gl3OPDqbFQrW9zX2aae5jzDhGMSSYWYt3xNpUY=;
	b=ORR3BvMMFOnEU73ZcNdEvo3LZ/Tmh6iiKjlotXJxKyU3kibhCytBzM35tmmP/2J5quy7
	 wB3OE9erdBCppR0DUAbNLGR0iBYAZbR99QC2eECXMY6uTTW0MkM828kLIOz75Q225JEzO
	 sO+wCHWRsOoKKtxjLg4jafqjd6Jm0iB7LgJgVpbjw1UsICsXrxMaIiJKdeU68P3yVayGD
	 EsrSVBBJ8PZXEa2ht8d05p+oxs9Z5/VTbZ9+6//Z8xHNBGaJwrU9y2kD5KTga4CJ2qc/D
	 5KjOkINs3ND66aRaIigORwBx8EiCAAL+CNQ3+fAA2b1l0QAYTQn/evmmxfuglg76ekQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=zuKHXnPR;
	arc=none smtp.remote-ip=57.103.64.197
Received: from outbound.pv.icloud.com (pv-2002g-snip4-6.eps.apple.com [57.103.64.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC22A606A325
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 05:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC22A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=zuKHXnPR
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-9 (Postfix) with ESMTPS id 72B8618001CA;
	Sat, 12 Dec 2026 05:27:10 +0000 (UTC)
X-ICL-RepId: 01a268b8-2d13-73b3-ab93-2e83e42e87df
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1797053234; x=1828589234; bh=0VmR8gl3OPDqbFQrW9zX2aae5jzDhGMSSYWYt3xNpUY=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=zuKHXnPRp7vE6aMvjM4tTbd8+RY4da0oS4OZUQqH/BtZLkC9sWuvU7AMgSVq4iXSlYrjJnygXo59E6Fvdx5t/dqJ4T/DiR02UrTALwR8bLT5Y1XU4I46LclNa6oPlhgUTHNY5lzwz3KSz1JqI7UgOc+1AfcqGjvs1I7nbEYvPltm0DtK60/T1H0v3DJJ2QwAwcXpJ66sq1yec9lT9Qybylr0fGWOqh5HFUTKfRuEnHnLKn/CWzFp3GIZmbjKdmM57F6dKCvd0ksJ7nLHys2lFgLrKuAXZmNo1PWL9PUMGs7092LYEQG5DB8SYU1Akw3hXMe5aDUnxgW3DORc89Z1Ug==
Received: from 260522-nscell (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-9 (Postfix) with ESMTPSA id 822C91800113;
	Sat, 12 Dec 2026 05:27:06 +0000 (UTC)
From: Wenmeng Luo <lwmacct@icloud.com>
To: Kees Cook <kees@kernel.org>
Cc: Andy Lutomirski <luto@amacapital.net>,
	Will Drewry <wad@chromium.org>,
	Shuah Khan <shuah@kernel.org>,
	Tycho Andersen <tycho@tycho.pizza>,
	Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	linux-hardening@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wenmeng Luo <lwmacct@icloud.com>
Subject: [PATCH 2/2] selftests/seccomp: test that poll() does not return spurious POLLERR on signal
Date: Sat, 12 Dec 2026 13:26:54 +0800
Message-ID: <20261212052654.422921-3-lwmacct@icloud.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212052654.422921-1-lwmacct@icloud.com>
References: <20261212052654.422921-1-lwmacct@icloud.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAyMSBTYWx0ZWRfX4SzjkwMDWa7q
 jmPuv0KdteyA428Vu2IUfkpYamwcm8M2Fgw7Q3+ru/16+Pnlvp0ZLK2dIjhk7p616lhgacgMDJj
 EMMMajS2Gcir76qPV8sZh8t8GvVXpP3KJ+oAPJD7dlD5KIF9902UHNcayLvzyXJhAd2ptQv/PRn
 yv1ZDxq02qNDt/ZzFkVVcHP1ZdvfcKc9/ND1SkYK0zY6fZTMfCc+eh4t8dz9ixjgQpUkTZOtMDo
 T21XWauHfsPdfCLZ4Gr4hkYkeM11/5DkEwFMjo/tWjMH+77mUJJn/M90NRsPkjIhBBL++bsnwi7
 h+8IU+NbakUDij1LbnOQFsQjn+AKCuslQOFkFbsOpXXJvjNqBuCI/bvWGXY4dc=
X-Authority-Info-Out: v=2.4 cv=c+0+0h9l c=1 sm=1 tr=0 ts=6b1cdb2f
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=3AWeltsKVFsA:10 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22
 a=AAKO-It69yxVJjVG_j8g:22 a=v3ZZPjhaAAAA:8 a=TXvsYAqPVi64BUDv8mEA:9
X-Proofpoint-GUID: j3RSjul0-55hunC3sG3JoubkVwLyzx88
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAyMSBTYWx0ZWRfX0QNxAYeLlnO8
 q+7Df5410jCxjRU/jbaF0jzld5c0HPxJdsBBVp9awtAMn+psFb4CqUeW6LGiAZHQWq90MtPb2p3
 /hQOp5P04naRZq2i4IIzZcGlY6ynku4=
X-Proofpoint-ORIG-GUID: j3RSjul0-55hunC3sG3JoubkVwLyzx88
X-JNJ: AAAAAAABU7SO8eOAN+d+MI2DZXaDLNjpilgluuig8XiGgYNQRZfZLzUtuhl1sZhKhTi/sD
 dLUoIjzMOSf76Xh4MvC1a+WhR/QTIZyStUwwS+Brh/7nikSzdMAUpdwT9Y1DhIN2wsvD7S
 O2ghFcZf+1YWg2Kv30Nms9J1R5QdQrzv5jZ3OFn7T3kQ+AqxcIRG2SIo9mx9gcjD4J2n1T
 DMEnzJv8rztalKBYA8MYDm6Y/CtKYM2gBAJTHWbP8A1jqUOtg/uul3BYSFZhBUGOwlcud5
 X1gAmzFWttge4tKh8BI2tkD7IpTPVoSKYniVSrHGTVfqw+B3fZdg0F169nkHGahdfAEBt3
 R/NWEdCPsHKCG3cetygl4qynbY8IjUJ00IMQ2FGBjPjdMGZR+A5GAlv+4ICp6fdExsO9in
 wkTBz9+DhJRDzmG+sOPmi7irrn8rXnt+e8R9snLkhb78RclOAfXxHwhUUUMXoPZIQjSlUY
 1czW0U5zH+rJrC7u2XbBY0ejnBvTqg0s9q1ctndM1c2878FEfp034F2piEIADVJfI3/Ks6
 /rb/CSNa7QaalY67ZPG4SYOipro7+B52+Uhx2A71bN6/MZH6UIrJNG1IN08+85MhH/GGaR
 yEM1FUW4gGNxL1B/XoVvtNxAQjhnUPfnSLw9AfINAIR08wTFFSTak1lYKQuEBwoKMwXwWP
 HT+LwMftnyfvzv9fa4P21VHgZylH7pxKkt13z77mhwuH3hi4oXBpEdAZ++R/hswQI7NXRS
 +AX622CBBw/qVhqGcnr+rNdIN3+accB2zUxu87+nGg0v5NSMWwGxOr8p6zqlAPcRtMJJjn
 W/Ee1YN3F82O4DtMdVaGCW6PASclksHgrgqQp2CtUcDnYIWt
X-Apple-Category-Label: MTgxOTY5MzM5MTE6JGNhdGVnb3J5JF9QZXJzb25hbCw=

Add a regression test (user_notification_poll_signal) that drives active
seccomp user notifications and contends on filter->notify_lock via
SECCOMP_IOCTL_NOTIF_ID_VALID while repeatedly delivering SIGUSR1 to the
thread calling poll() on the listener fd.

Before the fix in seccomp_notify_poll(), signal interruption during
mutex_lock_interruptible(&filter->notify_lock) produces a spurious
POLLERR on a healthy listener fd. Verify that POLLERR is never
observed.

Signed-off-by: Wenmeng Luo <lwmacct@icloud.com>
---
 tools/testing/selftests/seccomp/seccomp_bpf.c | 192 ++++++++++++++++++
 1 file changed, 192 insertions(+)

diff --git a/tools/testing/selftests/seccomp/seccomp_bpf.c b/tools/testing/selftests/seccomp/seccomp_bpf.c
index 730aaa21e..4ddccd40b 100644
--- a/tools/testing/selftests/seccomp/seccomp_bpf.c
+++ b/tools/testing/selftests/seccomp/seccomp_bpf.c
@@ -5606,6 +5606,198 @@ TEST(user_notification_wait_killable_after_reply)
 	EXPECT_EQ(0, WEXITSTATUS(status));
 }
 
+#define POLL_SIGNAL_TRACEES 8
+#define POLL_SIGNAL_RESPONDERS 4
+#define POLL_SIGNAL_CONTENDERS 4
+
+struct poll_signal_ctx {
+	int listener;
+	pthread_t poller;
+	int stop_workers;
+	int stop_tracees;
+	int stop_responders;
+	int resp_done[POLL_SIGNAL_RESPONDERS];
+};
+
+struct poll_signal_resp_arg {
+	struct poll_signal_ctx *ctx;
+	int idx;
+};
+
+static void *poll_signal_tracee(void *arg)
+{
+	struct poll_signal_ctx *ctx = arg;
+
+	while (!__atomic_load_n(&ctx->stop_tracees, __ATOMIC_RELAXED))
+		syscall(__NR_getppid);
+
+	return NULL;
+}
+
+static void *poll_signal_responder(void *arg)
+{
+	struct poll_signal_resp_arg *ra = arg;
+	struct poll_signal_ctx *ctx = ra->ctx;
+
+	while (!__atomic_load_n(&ctx->stop_responders, __ATOMIC_RELAXED)) {
+		struct seccomp_notif req = {};
+		struct seccomp_notif_resp resp = {};
+
+		if (ioctl(ctx->listener, SECCOMP_IOCTL_NOTIF_RECV, &req) < 0)
+			continue;
+
+		resp.id = req.id;
+		resp.flags = SECCOMP_USER_NOTIF_FLAG_CONTINUE;
+		ioctl(ctx->listener, SECCOMP_IOCTL_NOTIF_SEND, &resp);
+	}
+
+	__atomic_store_n(&ctx->resp_done[ra->idx], 1, __ATOMIC_RELEASE);
+	return NULL;
+}
+
+static void *poll_signal_contender(void *arg)
+{
+	struct poll_signal_ctx *ctx = arg;
+	__u64 id = 0;
+
+	while (!__atomic_load_n(&ctx->stop_workers, __ATOMIC_RELAXED))
+		ioctl(ctx->listener, SECCOMP_IOCTL_NOTIF_ID_VALID, &id);
+
+	return NULL;
+}
+
+static void *poll_signal_sender(void *arg)
+{
+	struct poll_signal_ctx *ctx = arg;
+	struct timespec ts = { .tv_sec = 0, .tv_nsec = 20000 };
+
+	while (!__atomic_load_n(&ctx->stop_workers, __ATOMIC_RELAXED)) {
+		pthread_kill(ctx->poller, SIGUSR1);
+		nanosleep(&ts, NULL);
+	}
+
+	return NULL;
+}
+
+TEST(user_notification_poll_signal)
+{
+	struct sigaction sa = { .sa_handler = signal_handler_nop };
+	struct poll_signal_ctx ctx = { .poller = pthread_self() };
+	struct poll_signal_resp_arg resp_args[POLL_SIGNAL_RESPONDERS];
+	pthread_t responders[POLL_SIGNAL_RESPONDERS];
+	pthread_t contenders[POLL_SIGNAL_CONTENDERS];
+	pthread_t tracees[POLL_SIGNAL_TRACEES];
+	pthread_t sig_thr;
+	struct timespec start, now;
+	int i, n_responders = 0, n_tracees = 0, n_contenders = 0;
+	bool sig_started = false;
+	int unexpected_errno = 0;
+	long pollerr = 0;
+	long ret;
+
+	ASSERT_EQ(sigaction(SIGUSR1, &sa, NULL), 0);
+
+	ret = prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0);
+	ASSERT_EQ(0, ret) {
+		TH_LOG("Kernel does not support PR_SET_NO_NEW_PRIVS!");
+	}
+
+	ctx.listener = user_notif_syscall(__NR_getppid,
+					  SECCOMP_FILTER_FLAG_NEW_LISTENER);
+	ASSERT_GE(ctx.listener, 0);
+
+	for (i = 0; i < POLL_SIGNAL_RESPONDERS; i++) {
+		resp_args[i].ctx = &ctx;
+		resp_args[i].idx = i;
+		if (pthread_create(&responders[i], NULL,
+				   poll_signal_responder, &resp_args[i]))
+			break;
+		n_responders++;
+	}
+	if (n_responders != POLL_SIGNAL_RESPONDERS)
+		goto cleanup;
+
+	for (i = 0; i < POLL_SIGNAL_TRACEES; i++) {
+		if (pthread_create(&tracees[i], NULL, poll_signal_tracee, &ctx))
+			break;
+		n_tracees++;
+	}
+	if (n_tracees != POLL_SIGNAL_TRACEES)
+		goto cleanup;
+
+	for (i = 0; i < POLL_SIGNAL_CONTENDERS; i++) {
+		if (pthread_create(&contenders[i], NULL,
+				   poll_signal_contender, &ctx))
+			break;
+		n_contenders++;
+	}
+	if (n_contenders != POLL_SIGNAL_CONTENDERS)
+		goto cleanup;
+
+	if (pthread_create(&sig_thr, NULL, poll_signal_sender, &ctx) == 0)
+		sig_started = true;
+	else
+		goto cleanup;
+
+	if (clock_gettime(CLOCK_MONOTONIC, &start) != 0) {
+		unexpected_errno = errno;
+		goto cleanup;
+	}
+
+	for (;;) {
+		struct pollfd pfd = {
+			.fd = ctx.listener,
+			.events = POLLIN,
+		};
+		int rc;
+
+		rc = poll(&pfd, 1, 50);
+		if (rc < 0) {
+			if (errno != EINTR) {
+				unexpected_errno = errno;
+				break;
+			}
+		} else if (rc > 0 && (pfd.revents & POLLERR)) {
+			pollerr++;
+			break;
+		}
+
+		clock_gettime(CLOCK_MONOTONIC, &now);
+		if ((now.tv_sec - start.tv_sec) * 1000000000LL +
+		    (now.tv_nsec - start.tv_nsec) >= 1000000000LL)
+			break;
+	}
+
+cleanup:
+	__atomic_store_n(&ctx.stop_workers, 1, __ATOMIC_RELAXED);
+	if (sig_started)
+		pthread_join(sig_thr, NULL);
+	for (i = 0; i < n_contenders; i++)
+		pthread_join(contenders[i], NULL);
+
+	__atomic_store_n(&ctx.stop_tracees, 1, __ATOMIC_RELAXED);
+	for (i = 0; i < n_tracees; i++)
+		pthread_join(tracees[i], NULL);
+
+	__atomic_store_n(&ctx.stop_responders, 1, __ATOMIC_RELAXED);
+	for (i = 0; i < n_responders; i++) {
+		while (!__atomic_load_n(&ctx.resp_done[i], __ATOMIC_ACQUIRE)) {
+			pthread_kill(responders[i], SIGUSR1);
+			usleep(1000);
+		}
+		pthread_join(responders[i], NULL);
+	}
+
+	close(ctx.listener);
+
+	EXPECT_EQ(n_responders, POLL_SIGNAL_RESPONDERS);
+	EXPECT_EQ(n_tracees, POLL_SIGNAL_TRACEES);
+	EXPECT_EQ(n_contenders, POLL_SIGNAL_CONTENDERS);
+	EXPECT_TRUE(sig_started);
+	EXPECT_EQ(unexpected_errno, 0);
+	EXPECT_EQ(pollerr, 0);
+}
+
 struct tsync_vs_thread_leader_args {
 	pthread_t leader;
 };
-- 
2.53.0

