Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472587;
	b=hrzo1S7cYSqZFh7ZFPbaTXiRS/kQA4KVzTTXrzqCtXua26qLHU3vUlqvp1YRctW6PuAi
	 ARF3RmZPm/uYsq975XfhuPEGd8rREWLG8WPcubxAR33fZ8LKVn7ZTr8kmJT+QLSHDZAZe
	 MGNdgjSJ6Zheuxn5kXh+gc2MOiNAI018rmoNALFK61HUTmz4398N2iIhZKXW1BxMq8RoV
	 AmQSc0KTsPyWV9dv01dlz2LhThhMqgsvdAK3xwlmcnA3NhUh8V7D0AVFJCUhyF4ee5eXi
	 4aicNkBID8XzMhPcRHxEbnd8PYBJvsw/x2ycqqAY2p1B0Traw77SmzEZYm79fT3mmDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DVvEkSPr0+b1TetJmQsvB5A1/2BV7cfrTF5xkTSveaA=;
	b=BCT+K/AySk8pXTlOVaVoIzvGk/h+zK2SW5J6/LrMMcYyp2f/i+OHIiTjLXAQiY6MQVIj
	 ihT+1CLRbLHYdJUY5pj/uqZQKACAZRdDlrFPzBsMKJEv6M5I6Vl8V4EIadYId7u2BC20B
	 eJHz4VXuEwPI7abJLfyppBWclMFPfHMLBSkPDAGVPFAaWp+8BGVBvSRr3iJ0fUYJjaHYa
	 Frk548lvTWfKXjEkBt2NjDncRRGG/Bs0nTKpZ5ohkc/fr7MzG3sjpGzAht9ujg8UmLKzC
	 hLpsNGTYRupx6nJYVWLKlRN9K3ITs+t0/sdXMmGaNUfHMn1zAAm5k1DdL70nrnMcIWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pzB9YS7r;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB95A606A326
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 01:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB95A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pzB9YS7r
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c51c54a17eso125504e87.2
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 17:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797472585; x=1798077385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DVvEkSPr0+b1TetJmQsvB5A1/2BV7cfrTF5xkTSveaA=;
        b=pzB9YS7rvtLGd7r3M8WqGOI8uoPBjDgeq0M/mlszpsuUpNaYX3+5TVanzulVA5RFRF
         HM54K+2+7fyDvBpxW0i5DEAht2Xkb3TcNw/6AM4s37mHEqawa51+/5QTNSRVEho/rSUR
         x3mYQD53gTJwc7Ccwwr20SEijBN9lzLbX0h+HvwNgW5FLBwtWSxq+HN1ajVLGkknsEI7
         6lrsEx2FxSepO7k/I5g9AsXAmkNZoro4BSDwYBlS8JcL+e2ADHiRQUQLd11NckpX7J90
         ZeYDkYugwbWMcyOipYBJmywLo8lzg+YypSLNbjoOntV/Ee/C5hGpNFmNSUgvgdqSJdHD
         o1/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472585; x=1798077385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DVvEkSPr0+b1TetJmQsvB5A1/2BV7cfrTF5xkTSveaA=;
        b=0yexRfrgJPKaKOnNfulxpwkeQNe76pbU4bpQusM8e2h1PxfCerRjDifFzSA4bua07U
         2lSSs41tTfQ5a/BB7Sb3ffUT3qQDdgdKybtm/33imPpXl272FNc9cTGfpGSI3mK90GC5
         c0s3ydMb3W7jQO6/KbJDDTKzLLUzjyvBRDyq5yDSlSFw7CAgGU5dtMCE+oYgYTq9MSIY
         i2P4ptEsg4n1CX33vRpQzNIgZ3wsT/VX3m+SFgcH8nPZ6rFpZe0cnUxkhU51Xpl+eLsw
         0pwoENNVJF3DIavXS1gNPqzwNYi4bEJXx7kPQgyToBProSiUxt7046A+Uz3azLUccj2w
         hHMw==
X-Forwarded-Encrypted: i=1; AL+hErFnffxhWmZLNC87rMb3Sz2TMDR8iBWlrS/gq8w91hKGm5/fvuP5tdkigOWCFwLxOlI+i7pzvIAOUFWAA5HnCmw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdUwZnVG62r0uoe0xm87f2JV1HR0TTsED4r+S5aWcV/e2sU+qk
	UmGLrCx4fD3ndyUJwxYABxfKdYZI32ZJIYQRL9a5t4S9TSBzmhyWrAoA
X-Gm-Gg: AZFdTZd/oM0qIJ9UKAkvTaMydzdxAxxdrubHvvVRnxJe7PgYTcJhQmBCkN+4hxkfTXi
	Mb6zzJkeQJ28GZLSShSbDmC1kg9pfiX1Hi2muI5wst6uRn0SmxSTTe+wBzOPvBWNL/MQfcSjCf2
	T+SQMDIwK5SPBxbefLiOegnlHExR1N02xNILBmtFzPyjTeDOtkoq0uGitG6mRkhXpZwPKR1mGYQ
	DzB+h7l+ZBiZUNEG77xsXf6tU/GZegxgjOYn62T2lyMUHY9jHUwPI3Xtlm/gzEZNWz1dnlK9CiP
	cmc9DTKH1/9dzuXx/ovAORbirEqGSSudn4TOO3k1C0S6cWOgvrtBxBK8stDDfqDKnSUXdbYd1/J
	8yvO68oE148rhMWrp6It4D31CC8IwYEXqNj6Zp7PPlC7z2N8mX1NvP9IgjOiByxQ98LHOs2Ou7/
	H8yBLUY0NkWw72sUvxKswxaxpyEF+2UwxqI6mNwctZ/uqR1jjp2bI6EIBfILjjOnmHu+zVOo+Bn
	p+Kut4NHeyVcjkbc6SnBHAQq0M+/+znTVvq3Eaj3pWhxfgEg5QKCtV3hcceNtmaaBtPHHArga/b
	aTQvHnkw2HSTOKxXng6Cj353Rc7LTxrPLMlDsluevarzLuE2NK7AOe0SHE1PrtKOgbAL0nUUYRu
	kkc/nMF/OC2pHxlessLrzYQ==
X-Received: by 2002:a05:6512:3b27:b0:5bf:a209:f81f with SMTP id 2adb3069b0e04-5c55aed0835mr94157e87.37.1797472584667;
        Wed, 16 Dec 2026 17:56:24 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d1f4sm1468166e87.55.2026.12.16.17.56.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 17:56:23 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiri Olsa <jolsa@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Shuah Khan <shuah@kernel.org>,
	KaFai Wan <kafai.wan@linux.dev>
Subject: [PATCH bpf-next v2 2/4] selftests/bpf: Add uprobe_multi leader exit test
Date: Thu, 17 Dec 2026 02:55:42 +0100
Message-ID: <20261217015555.30191-3-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217015555.30191-1-od.bjerke@gmail.com>
References: <20261217015555.30191-1-od.bjerke@gmail.com>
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

Add filter_leader_exit: the target's thread group leader exits before
the attach, and another thread hits the probe. The program must run.

Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---
 .../bpf/prog_tests/uprobe_multi_test.c        | 129 ++++++++++++++++++
 1 file changed, 129 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c b/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
index 7fbcfddc3cc3..bd826f36d5ba 100644
--- a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
+++ b/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
@@ -1212,6 +1212,133 @@ static void test_pid_filter_process(bool clone_vm)
 	uprobe_multi_pid_filter__destroy(skel);
 }
 
+/*
+ * Other tests attach to uprobe_multi_func_*() without a pid, which would
+ * install the breakpoint in the target regardless of the filter.
+ */
+noinline void uprobe_filter_leader_exit(void)
+{
+	asm volatile ("");
+}
+
+/* The leader has exited once it shows as a zombie. */
+static bool leader_is_zombie(void)
+{
+	char path[64], buf[512], *state;
+	bool zombie = false;
+	FILE *f;
+
+	snprintf(path, sizeof(path), "/proc/self/task/%d/stat", getpid());
+	f = fopen(path, "r");
+	if (!f)
+		return false;
+	if (fgets(buf, sizeof(buf), f)) {
+		/* the state follows the command name in parentheses */
+		state = strrchr(buf, ')');
+		zombie = state && !strncmp(state, ") Z", 3);
+	}
+	fclose(f);
+	return zombie;
+}
+
+static void *leader_exit_thread(void *arg)
+{
+	struct child *child = arg;
+	char c = 0;
+	int i;
+
+	/* wait for the leader to exit */
+	for (i = 0; !leader_is_zombie(); i++) {
+		if (i == 5000)
+			_exit(1);
+		usleep(1000);
+	}
+
+	/* let parent know we are ready */
+	if (write(child->c2p[1], &c, 1) != 1)
+		_exit(1);
+
+	/* wait for parent's kick */
+	if (read(child->go[0], &c, 1) != 1)
+		_exit(1);
+
+	uprobe_filter_leader_exit();
+	_exit(0);
+}
+
+/* Forks a child whose leader exits, while another thread carries on. */
+static int spawn_leader_exit(struct child *child)
+{
+	pthread_t thread;
+	char c;
+
+	/* pipe to notify child to hit the probe */
+	if (pipe(child->go))
+		return -1;
+	/* pipe to notify parent that the leader has exited */
+	if (pipe(child->c2p)) {
+		close(child->go[0]);
+		close(child->go[1]);
+		return -1;
+	}
+
+	child->pid = fork();
+	if (child->pid < 0) {
+		release_child(child);
+		return -1;
+	}
+
+	if (child->pid == 0) {
+		close(child->go[1]);
+		close(child->c2p[0]);
+		if (pthread_create(&thread, NULL, leader_exit_thread, child))
+			_exit(1);
+		pthread_exit(NULL);
+	}
+
+	/* so that read() sees EOF if the child exits before it is ready */
+	close(child->c2p[1]);
+	child->c2p[1] = -1;
+
+	if (read(child->c2p[0], &c, 1) != 1) {
+		release_child(child);
+		return -1;
+	}
+	return 0;
+}
+
+static void test_pid_filter_leader_exit(void)
+{
+	struct uprobe_multi_pid_filter *skel = NULL;
+	struct bpf_link *link = NULL;
+	static struct child child;
+
+	if (!ASSERT_OK(spawn_leader_exit(&child), "spawn_leader_exit"))
+		return;
+
+	skel = uprobe_multi_pid_filter__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "uprobe_multi_pid_filter__open_and_load"))
+		goto cleanup;
+
+	skel->bss->pids[0] = child.pid;
+	link = bpf_program__attach_uprobe_multi(skel->progs.uprobe_multi_0,
+						child.pid, "/proc/self/exe",
+						"uprobe_filter_leader_exit",
+						NULL);
+	if (!ASSERT_OK_PTR(link, "bpf_program__attach_uprobe_multi"))
+		goto cleanup;
+
+	kick_child(&child);
+
+	ASSERT_EQ(skel->bss->test[0][0], 1, "pid");
+	ASSERT_EQ(skel->bss->test[0][1], 0, "unknown");
+
+cleanup:
+	bpf_link__destroy(link);
+	release_child(&child);
+	uprobe_multi_pid_filter__destroy(skel);
+}
+
 static void test_session_skel_api(void)
 {
 	struct uprobe_multi_session *skel = NULL;
@@ -1460,6 +1587,8 @@ void test_uprobe_multi_test(void)
 		test_pid_filter_process(false);
 	if (test__start_subtest("filter_clone_vm"))
 		test_pid_filter_process(true);
+	if (test__start_subtest("filter_leader_exit"))
+		test_pid_filter_leader_exit();
 	if (test__start_subtest("session"))
 		test_session_skel_api();
 	if (test__start_subtest("session_single"))
-- 
2.50.1 (Apple Git-155)

