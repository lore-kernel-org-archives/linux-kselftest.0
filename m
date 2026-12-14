Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266839;
	b=A1TDaiscdyZ2I74nHSMU9o1vQPS40O1iKgddC2CvfosvCcem2ZLqXEoH+KcuNBp2g0h9
	 bsBaxf6sxXwz4LlJYfbl/pW488C4xuSs2mZIdu5sbs396QKt0xh0bEM4ruj0qlXCR4Qss
	 Z+40SFWdkz42VvRBKu3GYCP0YrurHDoFuuMy8t045WGHovD3I71j73nXaA+3BPK2tFXFJ
	 CCpFRmK9/iZtlAJ7EetUwvX7a9/ZLNvuKqBJJrkjDATNOlwfVwMTV62Rn1fqDh0iV6NzY
	 V3mIgtUHXV/KJNkPqbZQwT4fwV6HtFSbxKfUesRr5yf0kpTf/RHsamptM980LwyQmTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VvhQTDCBIu9fx7X8IFhoVNnAt7tZpmm/LzgWjmj09fo=;
	b=XT8uyyOARrzFFFCDPsn+KzDmtCkDLuAZJeTZgTmlHpkhZiIyou4Fgq6HAt8a6vdvqIFb
	 71Zf24ZDit9+u9L3A7V5ZXW4Tk0sXYhviAm10Y9h9zn6LfWh7/9f3+YuV1aZ2K/a2+5vj
	 sGaxxrxqCUUR7IJ0vogXKoNAHMNGHxofxsteA4MT9bX84azqIOUwYN6h4sHWdcziHjqek
	 lsRsMiB8lIwZ9JqMebOD4YDShlbIcNMDdAHVWNu9XwP/rHz4tVc0lc2RynsGl/FNHbSpe
	 Urp4NoEEx7gXfrmCZ+PjJLXnFldC1c6x7rtinXYdOkzSa1QFZl9uJn8KI4f319B6P4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRXMnHrZ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30854606A33E
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 16:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30854606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRXMnHrZ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso6723195eec.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 08:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797266838; x=1797871638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VvhQTDCBIu9fx7X8IFhoVNnAt7tZpmm/LzgWjmj09fo=;
        b=MRXMnHrZ3uC6RLxrLXo2zcECTvBI+YFGUtauUuHW1sbIq0UUZEe385ebWl+B33gMGw
         sT7vlRsQdbUNL2SqODBvlm64Ba/gwKMi/nqrMz3gKtZtmdVxKL7mA/PF23pkEZES5Atk
         r+CFqzWw/PzimK+W6aqM253mPGroIYceTvJqxDAmt8go5hcAQ5iQLZLQLYov+3nyIKPZ
         Mj76TH/FU6Tlt7Jtkas5rJKBOvcjvj3won+RY6KLJrruGjEnduIctze7E5A22kf+zsDM
         MQylucHdKjF1yubapFCg5UXY9V+m4eRF+vb6Eg8sj889w/MJNZZ0VgetDCQdurqkN/Ti
         JNhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266838; x=1797871638;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VvhQTDCBIu9fx7X8IFhoVNnAt7tZpmm/LzgWjmj09fo=;
        b=KchS2aX3BQhjjFwzgtEYUQS1LldI4sUu2cXXCbu/IRcApG+E6wvfLmh04asQSDNrRF
         8MUDdyDeegcp9PL8dOB0TAxlMLYkiNvpmIZ7H6eiulMmlRY27upzcug6CQyrX0hsxDzZ
         zbDJE5ZAhwv6jI9lKGu8sprtTUrj1dQYfbsKDkJ1SLNaXZwQWylOXnGJ1H9RXvfcZOpV
         ImdqzbpKr3bymz2YWuMyDL8izAfYS3Cp3T50nAX8wDpn19KRkgGqK05q+Pvp+KmM1dO/
         AWxXiRFCNMu8BNt/dInBRpataffzo2XDKED+vXB6rzhyhoH6U/xEfVS7sY+4xVDDKHXC
         bc8A==
X-Forwarded-Encrypted: i=1; AL+hErE8q5ID7DVIWj/mOfB/QFV4j7z+ii4TBLYFrFZBP8mW6Pn8rlRpMIKCnxAFqstK2tEBF2Go3VA1QccfJq4xJG8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEgt05upCglm9EnvYZ1nWa08BhyaYYZdBiw4pDVET+WBsgbell
	0AbVCj1qBSr/jehB4+SLRhRzAthXSjOXEyzmFQvV/m0jW8WTKi2C2Ov3
X-Gm-Gg: AZFdTZd9R/+f+5SDkFOdwuFS0Zwbvyx0V05AVPo59OyqqsCUNn/BpfOXVdSkN/1Ze8H
	sBRacBke5L4t6xkKDv981L9RHIu1INHH9Dhy9J1Eu0q6QYu3d7+s+K+0HOZYBe95Gd5z644k/90
	g4KrNmd8CHtvVCqNUizEIe6sOrv9pMotR5GhxQl0liLkDwFndinB052na1KmR6ikeIOU/xAA+N0
	X50aJnUs68k+viBuIKh8CONks0rh6obf+xTD7B2erhZeLjUOa5vjuGATXhPyOpBtDjYzGJjiw9f
	XqZ68tajOd5gfCmOlDN3NobGR5+1O9uDy6/cDYYOf5EYA/F8fzLthVI6xHGI+PLsG5G9b7BTs9W
	dFkVlNm3rMWoB6Fh/Z1JqW3aKhwXpuVOtTHBy2QlhupFe984ELqbWG1NppprSh3T4OSoUzJuA+B
	1t4xolDn2NWD6pLZ7AvY5h7pJVgumrITpoM5e01hr2TRifE8ue8zHAYWHWal6ROVJWaiSg/0/xa
	s5NaBOZ3JpX+NaeOdDgvj4vvwyZ89wcnwPnM01KAYC3GPIzBvK6kwR1biKesznzGDbFhERa/Mcb
	GuPhaeQ39I7z45lXi+u+s3I=
X-Received: by 2002:a05:7301:fa08:b0:387:7179:2219 with SMTP id 5a478bee46e88-389f645e2e7mr9813009eec.33.1797266838154;
        Mon, 14 Dec 2026 08:47:18 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm32052519eec.4.2026.12.14.08.47.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:47:17 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Brown <broonie@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/1] selftests/arm64: GCS must survive io_uring SQPOLL worker exit
Date: Mon, 14 Dec 2026 13:47:11 -0300
Message-ID: <20261214164711.300805-2-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164711.300805-1-ivanrwcm25@gmail.com>
References: <20261214164711.300805-1-ivanrwcm25@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SQPOLL threads are create_io_thread() workers (args->fn + CLONE_VM).
They inherit GCS tracking via arch_dup_task_struct(); without
gcs_reset_thread() their exit runs gcs_free() on the parent's stack.

Create a SQPOLL ring, wait for iou-sqp-* to appear and leave
/proc/self/task (close only queues async teardown), then check the
parent ss VMA count is unchanged. QEMU: pass with the reset, SIGSEGV
without it.

Include linux/stddef.h before io_uring.h. The arm64 kselftest build
uses tools/include/linux/types.h, which does not define
__DECLARE_FLEX_ARRAY.

Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
---
Changes in v2:
- Include linux/stddef.h before io_uring.h (kernel test robot).

v1: https://lore.kernel.org/all/20261030170046.439736-1-ivanrwcm25@gmail.com/

 tools/testing/selftests/arm64/gcs/Makefile    |   2 +-
 .../selftests/arm64/gcs/gcs-uring-worker.c    | 256 ++++++++++++++++++
 2 files changed, 257 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/arm64/gcs/gcs-uring-worker.c

diff --git a/tools/testing/selftests/arm64/gcs/Makefile b/tools/testing/selftests/arm64/gcs/Makefile
index f1365eea31c9..a427041f8cd1 100644
--- a/tools/testing/selftests/arm64/gcs/Makefile
+++ b/tools/testing/selftests/arm64/gcs/Makefile
@@ -7,7 +7,7 @@
 #
 
 TEST_GEN_PROGS := basic-gcs libc-gcs gcs-locking gcs-stress gcspushm gcsstr \
-		  gcs-clone-pidfd
+		  gcs-clone-pidfd gcs-uring-worker
 TEST_GEN_PROGS_EXTENDED := gcs-stress-thread
 
 LDLIBS+=-lpthread
diff --git a/tools/testing/selftests/arm64/gcs/gcs-uring-worker.c b/tools/testing/selftests/arm64/gcs/gcs-uring-worker.c
new file mode 100644
index 000000000000..d28781da9394
--- /dev/null
+++ b/tools/testing/selftests/arm64/gcs/gcs-uring-worker.c
@@ -0,0 +1,256 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * io_uring SQPOLL uses create_io_thread() (args->fn + CLONE_VM) and
+ * inherits GCS tracking via arch_dup_task_struct(). Without
+ * gcs_reset_thread() on that path, worker exit runs deactivate_mm()
+ * -> gcs_free() and unmaps the parent's GCS.
+ *
+ * close(2) on the ring only queues teardown; wait for the iou-sqp-*
+ * thread to leave /proc/self/task so gcs_free() has finished before
+ * counting VMAs.
+ *
+ * After enabling GCS, do not return from main() through libc frames
+ * that were pushed before enable.
+ */
+#define _GNU_SOURCE
+
+#include <dirent.h>
+#include <errno.h>
+#include <fcntl.h>
+/* tools/include/linux/types.h does not define __DECLARE_FLEX_ARRAY. */
+#include <linux/stddef.h>
+#include <linux/io_uring.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/auxv.h>
+#include <sys/mman.h>
+#include <sys/syscall.h>
+#include <unistd.h>
+
+#include <asm/hwcap.h>
+
+#include "kselftest.h"
+#include "gcs-util.h"
+
+#ifndef HWCAP_GCS
+#define HWCAP_GCS			(1UL << 32)
+#endif
+
+#ifndef __NR_io_uring_setup
+#define __NR_io_uring_setup		425
+#endif
+#ifndef __NR_io_uring_enter
+#define __NR_io_uring_enter		426
+#endif
+
+#define SQPOLL_WAIT_MS			5000
+
+struct uring {
+	int fd;
+	struct io_uring_params params;
+	void *sq;
+	size_t sq_len;
+	struct io_uring_sqe *sqes;
+	size_t sqes_len;
+};
+
+static int count_ss_vmas(void)
+{
+	FILE *f;
+	char line[256];
+	int vmas = 0;
+
+	f = fopen("/proc/self/smaps", "r");
+	if (!f)
+		ksft_exit_fail_msg("fopen /proc/self/smaps: %s\n",
+				   strerror(errno));
+
+	while (fgets(line, sizeof(line), f)) {
+		if (!strncmp(line, "VmFlags:", 8) && strstr(line, " ss"))
+			vmas++;
+	}
+	fclose(f);
+	return vmas;
+}
+
+static bool has_iou_sqp(void)
+{
+	DIR *d;
+	struct dirent *de;
+	char path[96], comm[32];
+	int fd, n;
+	bool found = false;
+
+	d = opendir("/proc/self/task");
+	if (!d)
+		return false;
+
+	while ((de = readdir(d))) {
+		if (de->d_name[0] < '1' || de->d_name[0] > '9')
+			continue;
+		if (snprintf(path, sizeof(path), "/proc/self/task/%s/comm",
+			     de->d_name) >= (int)sizeof(path))
+			continue;
+		fd = open(path, O_RDONLY);
+		if (fd < 0)
+			continue;
+		n = read(fd, comm, sizeof(comm) - 1);
+		close(fd);
+		if (n <= 0)
+			continue;
+		comm[n] = '\0';
+		if (!strncmp(comm, "iou-sqp-", 8)) {
+			found = true;
+			break;
+		}
+	}
+	closedir(d);
+	return found;
+}
+
+static int wait_iou_sqp(bool want, int timeout_ms)
+{
+	int slept = 0;
+
+	while (has_iou_sqp() != want) {
+		if (slept >= timeout_ms)
+			return -ETIMEDOUT;
+		usleep(1000);
+		slept++;
+	}
+	return 0;
+}
+
+static void uring_close(struct uring *r)
+{
+	if (r->sqes && r->sqes != MAP_FAILED) {
+		munmap(r->sqes, r->sqes_len);
+		r->sqes = MAP_FAILED;
+	}
+	if (r->sq && r->sq != MAP_FAILED) {
+		munmap(r->sq, r->sq_len);
+		r->sq = MAP_FAILED;
+	}
+	if (r->fd >= 0) {
+		close(r->fd);
+		r->fd = -1;
+	}
+}
+
+static int uring_sqpoll_open(struct uring *r)
+{
+	size_t cq_len;
+	int ret;
+
+	memset(r, 0, sizeof(*r));
+	r->fd = -1;
+	r->sq = MAP_FAILED;
+	r->sqes = MAP_FAILED;
+
+	r->params.flags = IORING_SETUP_SQPOLL;
+	r->params.sq_thread_idle = 100;
+	r->fd = syscall(__NR_io_uring_setup, 8, &r->params);
+	if (r->fd < 0)
+		return -errno;
+
+	if (!(r->params.features & IORING_FEAT_SINGLE_MMAP)) {
+		ret = -EOPNOTSUPP;
+		goto err;
+	}
+
+	r->sq_len = r->params.sq_off.array +
+		    r->params.sq_entries * sizeof(unsigned int);
+	cq_len = r->params.cq_off.cqes +
+		 r->params.cq_entries * sizeof(struct io_uring_cqe);
+	if (cq_len > r->sq_len)
+		r->sq_len = cq_len;
+
+	r->sq = mmap(NULL, r->sq_len, PROT_READ | PROT_WRITE,
+		     MAP_SHARED | MAP_POPULATE, r->fd, IORING_OFF_SQ_RING);
+	if (r->sq == MAP_FAILED) {
+		ret = -errno;
+		goto err;
+	}
+
+	r->sqes_len = r->params.sq_entries * sizeof(struct io_uring_sqe);
+	r->sqes = mmap(NULL, r->sqes_len, PROT_READ | PROT_WRITE,
+		       MAP_SHARED | MAP_POPULATE, r->fd, IORING_OFF_SQES);
+	if (r->sqes == MAP_FAILED) {
+		ret = -errno;
+		goto err;
+	}
+
+	return 0;
+err:
+	uring_close(r);
+	return ret;
+}
+
+int main(void)
+{
+	struct uring ring;
+	unsigned long gcs_mode;
+	long rc;
+	int vmas0, vmas1;
+
+	ksft_print_header();
+
+	if (!(getauxval(AT_HWCAP) & HWCAP_GCS))
+		ksft_exit_skip("GCS not supported\n");
+
+	rc = my_syscall2(__NR_prctl, PR_GET_SHADOW_STACK_STATUS, &gcs_mode);
+	if (rc)
+		ksft_exit_fail_msg("PR_GET_SHADOW_STACK_STATUS: %ld\n", rc);
+
+	if (!(gcs_mode & PR_SHADOW_STACK_ENABLE)) {
+		rc = my_syscall2(__NR_prctl, PR_SET_SHADOW_STACK_STATUS,
+				 PR_SHADOW_STACK_ENABLE);
+		if (rc == -EOPNOTSUPP || rc == -EINVAL || rc == -EBUSY)
+			ksft_exit_skip("cannot enable GCS: %ld\n", rc);
+		if (rc)
+			ksft_exit_fail_msg("PR_SET_SHADOW_STACK_STATUS: %ld\n",
+					   rc);
+	}
+
+	rc = uring_sqpoll_open(&ring);
+	if (rc == -ENOSYS || rc == -EINVAL || rc == -EPERM ||
+	    rc == -EOPNOTSUPP || rc == -EACCES)
+		ksft_exit_skip("io_uring SQPOLL unavailable: %s\n",
+			       strerror(-rc));
+	if (rc)
+		ksft_exit_fail_msg("io_uring_setup SQPOLL: %s\n",
+				   strerror(-rc));
+
+	rc = syscall(__NR_io_uring_enter, ring.fd, 0, 0,
+		     IORING_ENTER_SQ_WAKEUP, NULL, 0);
+	if (rc < 0)
+		ksft_exit_fail_msg("io_uring_enter SQ_WAKEUP: %s\n",
+				   strerror(errno));
+
+	if (wait_iou_sqp(true, SQPOLL_WAIT_MS)) {
+		uring_close(&ring);
+		ksft_exit_fail_msg("SQPOLL thread did not appear\n");
+	}
+
+	vmas0 = count_ss_vmas();
+	if (vmas0 < 1) {
+		uring_close(&ring);
+		ksft_exit_fail_msg("expected a GCS VMA before worker exit\n");
+	}
+
+	ksft_set_plan(1);
+
+	uring_close(&ring);
+
+	if (wait_iou_sqp(false, SQPOLL_WAIT_MS))
+		ksft_exit_fail_msg("SQPOLL thread did not exit\n");
+
+	vmas1 = count_ss_vmas();
+	ksft_test_result(vmas1 == vmas0,
+			 "parent GCS VMA survives SQPOLL exit (%d -> %d)\n",
+			 vmas0, vmas1);
+
+	ksft_finished();
+}
-- 
2.43.0

