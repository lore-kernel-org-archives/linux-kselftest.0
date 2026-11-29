Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987662;
	b=DgebgvDA2WJ5eJ7+MPg5DaqrdEpmU6hudO/ILveRGnjf+rwIu2DQOuVIFMl9qJXwF3uo
	 3ENp/E4BAWIyp9yTN5gBGPHrQLre1y4HlG36ku8fYO8Wt5hFU4icaHbUyB9DO4LRwMBFs
	 RKsfrCpaXypFDe+6Le7dBuaJILINN4zwuO/797V4vB4SDTJF3F1GLKiQh4e9Ddq/5105F
	 FmuG14GlYJxzdMLtS2aKiyCmkQ9V7Nf8yju7eAGOWAjFTIKfG48Kk7fBw0oRTOsgKCGY+
	 zzHfM1a4uney+8hu7CNgVWGNmtmunF3sPAD3gXLWAlezvJwzE7X2gyQHeWgg5Ov/pQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TeIi09Y+/HFn+YPw4tgVG9g8NYvFZFGltbgTxwwi4Zo=;
	b=Liq0G11fRTscklbLAzwmO8LF4evzaUGO4ym5ZbqIaaRvxNdaOWSlPRInCIe3Ocp3FF09
	 VQ1/g3Jj6CB/WwqC3gIF2usz1mj2V34uXrJxMeRNKmfumvrc3C3U1xd4B65GoXbCtLIfE
	 imB0TmhDoZUqcwzsxgmt0su381MN8bQFZ9E2/QDsusU7vZfPOV/T7Vq/3LVty0JQexH5V
	 8+oRDJNFrpbVTw1lb240kFqjWru9sJFNT0if5GC0IGmAaZk9363xL0BfzAcdMs3Pd5kt6
	 tAZoKXP2spu9HMWmhECRCRqFFLwWqg0fpLdyhZesDjiMXs3AhBGXqwSLwOx7ZiWxsZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMfl4o00;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC16C606A32A
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 21:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC16C606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMfl4o00
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4aa5833c263so9498802f8f.2
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 13:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987660; x=1796592460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TeIi09Y+/HFn+YPw4tgVG9g8NYvFZFGltbgTxwwi4Zo=;
        b=gMfl4o001l8Xj27ZGpImcLERIkn/DxlwkLWMFxYs+LCA25mjkox6atb8gp5rthnn9E
         Sp5SB31b7wHlHdavspGgAN5ZQle9zqEThyRi3uaVHqwXqh/DO+raC560VGiWXwcj5D0m
         AHiahSM2PALauzmeaTYxJrBDlDqC/57nXTduoGG9rIuUCpeHHgpoZNaB9RJV6R2F9xA3
         y1pHHU7RJO8Z23tMyzPNCiaXObKMSpPo5zAiCtSnbDTBUkMUgOJS8KiEREQIpKwoMscq
         AMXqxOQLUv2oh6fwIEhPvrvxOboXlMXiE39GhW7n7xl8EPMwHs7wbfIVYNA7XF5o2eE1
         8I7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987660; x=1796592460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TeIi09Y+/HFn+YPw4tgVG9g8NYvFZFGltbgTxwwi4Zo=;
        b=fzwNfj0CoiHc7U4QsmE55HP4X38kiNV4Mri3hTNkT9xa6x9BeRoFxl8uCCvaMn/t/+
         mO1EG6AqR10WuiTbudF0s/79HljolVZPyO/mwwrPWlkX9SjIXX6vkD1/zt4+9WBli3Fp
         IK+QuskAGLhddS2ukeyJNgBy8miY/9XgOEqGX8oNqpFPN3S/9BCnQzJQG1fECQwFkKQT
         llSSTaR0kI8o+ne6rtnQfUk1ABAbCiEiYOz75ZgzYPvSc1fLDhGOYZDdojQHLvgElxsp
         xv1XytaRtmCSO4ZhqiVXeDicK/Tu3Wc0+d768rG6XlAueDC5m1qqwNtmkPTsE43iablB
         Vzkg==
X-Forwarded-Encrypted: i=1; AL+hErHsHkVEW/d3Bu/fF8+pAtCEN8O9CGPS1ZD/A9cBvTn/HiIFGkQ6lLAmUNN0qi7DHVhuLAtTdQsAwSH13mMaTXw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BN4FVc/hvea5ScmHTM3kEbwFOU/QTlBEec0L4M/0LUmy/Wwcs
	XosxsaNdRPSqj07I9S0knIRNPsyPml8VfusGOVMS6oJ+I6InWvWDbzM7
X-Gm-Gg: AZFdTZcUbTVIz7rq+VgjQL9oX3iGb+UyvIJffJyCS9nPOKnccTteGJxlKNVghu0erMN
	aAjVOfZKq6eOL0b+h/CCh0c3K4RIMWcfEpN072hHWnTZyUUldGy1+ss+nAoaI/2ORv/1BKFjk1L
	3IZC1RsgxoX7yhq9SCIFdY4XS0jb9hCuouLn2UFV0jhptWGuUqLPD2kgxOs7afPZydX3/M4SgKk
	ImAbXI4+958Mo5bxQsWXZ1mZcJOikDnx0Aa8cFvavHRM00Uv8iekBU4H3d1L+YtJeQmyyblO4ss
	xg+8BLQD4IFoeSPGdxHJ9dJqkvxdLr0rgWrFsBmPDof1O1PlMF1SdRaYMeqwLDcPDwPDjUwxMfz
	BBCoh5bitfLqTz5MID+rZOn4/Gseg9ZLEuSEeWL0vR+i7fErF+b2iYEIJfOdIKr7c3sQWkudh3A
	1LZ5FXxgT0XjCqvM1a8I14iQ5wk2U1c9AadRU8cOY79hc/GGCy1AFH9eA+hWECEAeGRHFd9Pemg
	CSOMuYKhuielqlCp0i+GlkrKc/B8l2ZAJE5MRDV+YoW+OfaTQ4BgW6xLSo0RQNOKtnz1uetoU99
	7k5Jbm7vGmT5dOPXDlSdWd4r74Oek4R1A+1UippvqvoUQUtzdTnJcPpJxzU2nKdsXoWnOFRF2y9
	Q19YCPDakQjy1tw==
X-Received: by 2002:a05:600c:1911:b0:4a2:150f:1607 with SMTP id 5b1f17b1804b1-4bb8880a584mr630784215e9.13.1795987660133;
        Sun, 29 Nov 2026 13:27:40 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm61090172f8f.48.2026.11.29.13.27.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:27:39 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Oleg Nesterov <oleg@redhat.com>,
	Josh Triplett <josh@joshtriplett.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	David Carlier <devnexen@gmail.com>
Subject: [RFC PATCH 2/2] selftests/pidfd: test PIDFD_GETFD_NO_SELF
Date: Sun, 29 Nov 2026 21:27:32 +0000
Message-ID: <20261129212732.805592-3-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261129212732.805592-1-devnexen@gmail.com>
References: <20261129212732.805592-1-devnexen@gmail.com>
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

Check that pidfd_getfd() with PIDFD_GETFD_NO_SELF fails with ELOOP for
the caller's own process, for a sibling thread and for a CLONE_FILES
child, and that it succeeds for a forked child and for a CLONE_FILES
child once it has unshared its file descriptor table.

The existing flags_set test passed 1 as an invalid flag value. That is
now PIDFD_GETFD_NO_SELF, so pass the remaining bits instead.

Signed-off-by: David Carlier <devnexen@gmail.com>
---
 tools/testing/selftests/pidfd/pidfd.h         |   4 +
 .../selftests/pidfd/pidfd_getfd_test.c        | 177 +++++++++++++++++-
 2 files changed, 180 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/pidfd/pidfd.h b/tools/testing/selftests/pidfd/pidfd.h
index cf146d327334..001d616218cf 100644
--- a/tools/testing/selftests/pidfd/pidfd.h
+++ b/tools/testing/selftests/pidfd/pidfd.h
@@ -196,6 +196,10 @@
 #define PIDFD_THREAD O_EXCL
 #endif
 
+#ifndef PIDFD_GETFD_NO_SELF
+#define PIDFD_GETFD_NO_SELF (1UL << 0) /* Fail if target shares caller's fd table */
+#endif
+
 struct pidfd_info {
 	__u64 mask;
 	__u64 cgroupid;
diff --git a/tools/testing/selftests/pidfd/pidfd_getfd_test.c b/tools/testing/selftests/pidfd/pidfd_getfd_test.c
index ea45b37001b0..2c858a70a50b 100644
--- a/tools/testing/selftests/pidfd/pidfd_getfd_test.c
+++ b/tools/testing/selftests/pidfd/pidfd_getfd_test.c
@@ -6,6 +6,7 @@
 #include <limits.h>
 #include <linux/types.h>
 #include <poll.h>
+#include <pthread.h>
 #include <sched.h>
 #include <signal.h>
 #include <stdio.h>
@@ -237,10 +238,184 @@ TEST_F(child, test_unknown_fd)
 
 TEST(flags_set)
 {
-	ASSERT_EQ(-1, sys_pidfd_getfd(0, 0, 1));
+	ASSERT_EQ(-1, sys_pidfd_getfd(0, 0, (int)~PIDFD_GETFD_NO_SELF));
 	EXPECT_EQ(errno, EINVAL);
 }
 
+/*
+ * A kernel that does not know PIDFD_GETFD_NO_SELF rejects it with EINVAL
+ * before looking at the pidfd.
+ */
+static bool no_self_supported(void)
+{
+	return !(sys_pidfd_getfd(-1, 0, PIDFD_GETFD_NO_SELF) < 0 &&
+		 errno == EINVAL);
+}
+
+TEST_F(child, no_self_other_process)
+{
+	int fd;
+
+	if (!no_self_supported())
+		SKIP(return, "PIDFD_GETFD_NO_SELF not supported");
+
+	/* A forked child has its own fd table, so the flag does not apply. */
+	fd = sys_pidfd_getfd(self->pidfd, self->remote_fd, PIDFD_GETFD_NO_SELF);
+	ASSERT_GE(fd, 0);
+
+	close(fd);
+}
+
+TEST(no_self_own_process)
+{
+	int pidfd, memfd, fd;
+
+	if (!no_self_supported())
+		SKIP(return, "PIDFD_GETFD_NO_SELF not supported");
+
+	memfd = sys_memfd_create("test", 0);
+	ASSERT_GE(memfd, 0);
+
+	pidfd = sys_pidfd_open(getpid(), 0);
+	ASSERT_GE(pidfd, 0);
+
+	errno = 0;
+	EXPECT_EQ(-1, sys_pidfd_getfd(pidfd, memfd, PIDFD_GETFD_NO_SELF));
+	EXPECT_EQ(ELOOP, errno);
+
+	/* Without the flag the caller can still duplicate its own fd. */
+	fd = sys_pidfd_getfd(pidfd, memfd, 0);
+	EXPECT_GE(fd, 0);
+	if (fd >= 0)
+		close(fd);
+
+	close(pidfd);
+	close(memfd);
+}
+
+struct no_self_thread_args {
+	int tid_fd;
+	int wait_fd;
+};
+
+static void *no_self_thread_fn(void *data)
+{
+	struct no_self_thread_args *args = data;
+	pid_t tid = syscall(__NR_gettid);
+	char c;
+
+	if (write(args->tid_fd, &tid, sizeof(tid)) != sizeof(tid))
+		return NULL;
+
+	/* Stay alive until the main thread is done with our pidfd. */
+	if (read(args->wait_fd, &c, 1) < 0)
+		return NULL;
+
+	return NULL;
+}
+
+TEST(no_self_thread)
+{
+	struct no_self_thread_args args;
+	int tid_pipe[2], wait_pipe[2];
+	int pidfd, fd, err;
+	pthread_t thread;
+	pid_t tid;
+
+	if (!no_self_supported())
+		SKIP(return, "PIDFD_GETFD_NO_SELF not supported");
+
+	ASSERT_EQ(0, pipe(tid_pipe));
+	ASSERT_EQ(0, pipe(wait_pipe));
+	args.tid_fd = tid_pipe[1];
+	args.wait_fd = wait_pipe[0];
+
+	ASSERT_EQ(0, pthread_create(&thread, NULL, no_self_thread_fn, &args));
+	ASSERT_EQ(sizeof(tid), read(tid_pipe[0], &tid, sizeof(tid)));
+
+	pidfd = sys_pidfd_open(tid, PIDFD_THREAD);
+	ASSERT_GE(pidfd, 0);
+
+	/* A thread shares the fd table of the caller. */
+	errno = 0;
+	fd = sys_pidfd_getfd(pidfd, wait_pipe[0], PIDFD_GETFD_NO_SELF);
+	err = errno;
+
+	ASSERT_EQ(1, write(wait_pipe[1], "X", 1));
+	ASSERT_EQ(0, pthread_join(thread, NULL));
+
+	EXPECT_EQ(-1, fd);
+	EXPECT_EQ(ELOOP, err);
+
+	close(pidfd);
+}
+
+static int no_self_clone_files_child(int sk)
+{
+	char c;
+
+	if (prctl(PR_SET_PDEATHSIG, SIGKILL))
+		return -1;
+
+	/* The fd table is shared with the parent: do not close anything. */
+	while (recv(sk, &c, 1, 0) == 1) {
+		if (c == 'X')
+			return 0;
+		if (c != 'U' || unshare(CLONE_FILES))
+			return -1;
+		if (send(sk, &c, 1, 0) != 1)
+			return -1;
+	}
+
+	return -1;
+}
+
+TEST(no_self_clone_files)
+{
+	int sk_pair[2], pidfd, memfd, fd;
+	pid_t pid;
+	char c;
+
+	if (!no_self_supported())
+		SKIP(return, "PIDFD_GETFD_NO_SELF not supported");
+
+	ASSERT_EQ(0, socketpair(PF_LOCAL, SOCK_SEQPACKET, 0, sk_pair));
+
+	memfd = sys_memfd_create("test", 0);
+	ASSERT_GE(memfd, 0);
+
+	pid = create_child(&pidfd, CLONE_FILES);
+	ASSERT_GE(pid, 0);
+
+	if (pid == 0) {
+		if (no_self_clone_files_child(sk_pair[1]))
+			_exit(EXIT_FAILURE);
+		_exit(EXIT_SUCCESS);
+	}
+
+	/* A different process, but it shares the fd table of the caller. */
+	errno = 0;
+	EXPECT_EQ(-1, sys_pidfd_getfd(pidfd, memfd, PIDFD_GETFD_NO_SELF));
+	EXPECT_EQ(ELOOP, errno);
+
+	/* Once the child has unshared its fd table it is a valid target. */
+	ASSERT_EQ(1, send(sk_pair[0], "U", 1, 0));
+	ASSERT_EQ(1, recv(sk_pair[0], &c, 1, 0));
+
+	fd = sys_pidfd_getfd(pidfd, memfd, PIDFD_GETFD_NO_SELF);
+	EXPECT_GE(fd, 0);
+	if (fd >= 0)
+		close(fd);
+
+	ASSERT_EQ(1, send(sk_pair[0], "X", 1, 0));
+	EXPECT_EQ(0, wait_for_pid(pid));
+
+	close(pidfd);
+	close(memfd);
+	close(sk_pair[0]);
+	close(sk_pair[1]);
+}
+
 TEST_F(child, no_strange_EBADF)
 {
 	struct pollfd fds;
-- 
2.55.0

