Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798193621;
	b=cWMAJB3qcyggkyOEiYbPibItshdAq27+brfXfZSUGm+mJNFF3ahDkkzO7EWL89XINjxz
	 A/xd7SyS55YzQQUK8ZAAG+er0WKb8+JCF/YbhY7Mv1PPdfYEykbYwpz7wGbpGlnSzNI6N
	 3kkY5Ph5YsLkT+8KXpradFbBetNRl3AmjrHOtxhpYZ74PglndfUVWQ7JCo2ca/kje5hLq
	 DM6ZlJdH63tes79F6B0I8Hjaxv+y2a7aZiDbkZB1HBRN/+tk+3t8g3LJRrgDARB5ce+KR
	 SEi0Bw59lk6KZF+ulpuwtBOxYUh4EBMNMZ169XGpQNt7uYizfsZTWeepYr3y+fuNj5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798193621;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=5ST3PDtaOFEJm5dZEsWnPmPeYiu4KxvLgj2259rMo08=;
	b=lrSyXAE9W1LajFbZ0Cursdz7vOdygsx66yEXZS56XttlJkDDoSTAQGUL77Tlzv1BXPZc
	 fwshtMHhJEMDXP9NsoVrl5FHktP6vqeNmGpVACv52WhBZzR/r9re5sEnDH90/d7p1CClS
	 +7imRI4Q1A9xolAMGWSopiTpckHK9slsVlNlT7/yqL11YgAGKvJFVTmQmv5QVX+/o/HP5
	 NrdVVinQ3CvrwhUzgqd7MPXBonSToIh5TXa7uMWoe8cQFXU3AxEfqdxe7Go6w76qSeWoG
	 KykZILQbT65wfdThVfgpZC6w3LAj5PA9P/frgGMSPCrhaFWhChZNk9zFxLp6V5Oo0Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=DJfYIoyD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96409606A31A;
	Fri, 25 Dec 2026 10:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96409606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=DJfYIoyD
ARC-Seal: i=1; a=rsa-sha256; t=1798193608; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=VOB0r1DC7g0/UgtyDK4KOhJ+JINPD83TcFzZdhh15PYkvlu58oVi4sWpIsYgix/wIFIatIZkE1EYzs4S+pfemqGv+YsgtK1sHSRjldsSNwX7PS9jeMBhlAcaEttzSmlRfDZSgFrdWl0nlmWbNi2DlxCr3v9bIaCHKNdW8Cpbjmk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798193608; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=5ST3PDtaOFEJm5dZEsWnPmPeYiu4KxvLgj2259rMo08=; 
	b=dYgcpJS9s6jtKww8jnUlY0bd6XWRjeEAM6DwrvMRM2T/11tWIzjW3fUVO/SjkaipfHZPJ1RRDW/zywAR7hJLotGOkTerFHLChizVNlsSqvO0TsTSlpvVoZwmcR1WdNMNG94XQANDn8KjahIQHD7NNw/ocGv+9LGdAvb0d/0kQAw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=DJfYIoyD/1UTjUE1pWpoaORLwwfMHPAMm4iDBb/YLf3fxDQUcoFfjtfWOYSxqn8fQlPRxAbesOKOzwkThuOJykER/PoAPo5fTW7rjHRO4Mj9m9pEUkauDJX5ylgR4+0esqNc96zCsHn0+CRro1xFHlmPnmA4N13/16sXfiKMqNY=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=5ST3PDtaOFEJm5dZEsWnPmPeYiu4KxvLgj2259rMo08=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 17981936049131007.10356337853;
	Fri, 25 Dec 2026 02:13:24 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: Jeff Layton <jlayton@kernel.org>,
	fuse-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 2/2] selftests/fuse: test unlocking of OFD locks on close
Date: Fri, 25 Dec 2026 02:13:18 -0800
Message-ID: <20261225101318.36967-3-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261225101318.36967-1-laveeshb@laveeshbansal.com>
References: <20261225101318.36967-1-laveeshb@laveeshbansal.com>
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
X-ZohoMailClient: External

Add a test that checks that an OFD lock held by the server is
dropped on the last close of a file and on munmap() but not
while a reference remains.

Signed-off-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
---
 .../selftests/filesystems/fuse/.gitignore     |   1 +
 .../selftests/filesystems/fuse/Makefile       |   2 +
 .../filesystems/fuse/fuse_ofd_lock_test.c     | 188 ++++++++++++++++++
 3 files changed, 191 insertions(+)
 create mode 100644 tools/testing/selftests/filesystems/fuse/fuse_ofd_lock_test.c

diff --git a/tools/testing/selftests/filesystems/fuse/.gitignore b/tools/testing/selftests/filesystems/fuse/.gitignore
index 0fe64246100b5..a6ea1dfd06794 100644
--- a/tools/testing/selftests/filesystems/fuse/.gitignore
+++ b/tools/testing/selftests/filesystems/fuse/.gitignore
@@ -9,3 +9,4 @@ fuse_acl_cache_test
 fuse_symlink_cache_test
 fuse_readdir_cache_test
 fuse_readdir_long_name_test
+fuse_ofd_lock_test
diff --git a/tools/testing/selftests/filesystems/fuse/Makefile b/tools/testing/selftests/filesystems/fuse/Makefile
index 66690a32e24c1..f7b5a372f4f90 100644
--- a/tools/testing/selftests/filesystems/fuse/Makefile
+++ b/tools/testing/selftests/filesystems/fuse/Makefile
@@ -10,6 +10,7 @@ TEST_GEN_PROGS += fuse_acl_cache_test
 TEST_GEN_PROGS += fuse_symlink_cache_test
 TEST_GEN_PROGS += fuse_readdir_cache_test
 TEST_GEN_PROGS += fuse_readdir_long_name_test
+TEST_GEN_PROGS += fuse_ofd_lock_test
 TEST_GEN_FILES := fuse_mnt
 
 include ../../lib.mk
@@ -38,5 +39,6 @@ $(OUTPUT)/fuse_acl_cache_test: fuse_common.c fuse_acl_cache_test.c
 $(OUTPUT)/fuse_symlink_cache_test: fuse_common.c fuse_symlink_cache_test.c
 $(OUTPUT)/fuse_readdir_cache_test: fuse_common.c fuse_readdir_cache_test.c
 $(OUTPUT)/fuse_readdir_long_name_test: fuse_common.c fuse_readdir_long_name_test.c
+$(OUTPUT)/fuse_ofd_lock_test: fuse_common.c fuse_ofd_lock_test.c
 
 EXTRA_CLEAN := fuse_common.o
diff --git a/tools/testing/selftests/filesystems/fuse/fuse_ofd_lock_test.c b/tools/testing/selftests/filesystems/fuse/fuse_ofd_lock_test.c
new file mode 100644
index 0000000000000..a3a09f3b8eb7f
--- /dev/null
+++ b/tools/testing/selftests/filesystems/fuse/fuse_ofd_lock_test.c
@@ -0,0 +1,188 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Check that an OFD lock held by a FUSE server is dropped on the last close
+ * of the file, and not before.
+ */
+
+#include <fcntl.h>
+#include <stdbool.h>
+#include <sys/mman.h>
+
+#include "kselftest_harness.h"
+
+#include "fuse_common.h"
+
+#define FILE_INO	2
+#define FILE_NAME	"file"
+
+/* The server's only lock: a write lock on the whole file. */
+static bool locked;
+static uint64_t lock_owner;
+
+static void fill_stat(fuse_ino_t ino, struct stat *st)
+{
+	st->st_ino = ino;
+	st->st_mode = ino == FUSE_ROOT_ID ? S_IFDIR | 0755 : S_IFREG | 0644;
+	st->st_nlink = 1;
+}
+
+static void fs_lookup(fuse_req_t req, fuse_ino_t parent, const char *name)
+{
+	struct fuse_entry_param e = { .ino = FILE_INO };
+
+	if (parent != FUSE_ROOT_ID || strcmp(name, FILE_NAME)) {
+		fuse_reply_err(req, ENOENT);
+		return;
+	}
+	fill_stat(e.ino, &e.attr);
+	fuse_reply_entry(req, &e);
+}
+
+static void fs_getattr(fuse_req_t req, fuse_ino_t ino,
+		       struct fuse_file_info *fi)
+{
+	struct stat st = {};
+
+	fill_stat(ino, &st);
+	fuse_reply_attr(req, &st, 0);
+}
+
+static void fs_open(fuse_req_t req, fuse_ino_t ino, struct fuse_file_info *fi)
+{
+	fuse_reply_open(req, fi);
+}
+
+static void fs_getlk(fuse_req_t req, fuse_ino_t ino, struct fuse_file_info *fi,
+		     struct flock *lock)
+{
+	if (!locked || lock_owner == fi->lock_owner)
+		lock->l_type = F_UNLCK;
+	fuse_reply_lock(req, lock);
+}
+
+static void fs_setlk(fuse_req_t req, fuse_ino_t ino, struct fuse_file_info *fi,
+		     struct flock *lock, int sleep)
+{
+	bool other = locked && lock_owner != fi->lock_owner;
+
+	if (lock->l_type == F_UNLCK) {
+		if (!other)
+			locked = false;
+		fuse_reply_err(req, 0);
+		return;
+	}
+	if (!other) {
+		locked = true;
+		lock_owner = fi->lock_owner;
+	}
+	fuse_reply_err(req, other ? EAGAIN : 0);
+}
+
+static const struct fuse_lowlevel_ops fs_ops = {
+	.lookup		= fs_lookup,
+	.getattr	= fs_getattr,
+	.open		= fs_open,
+	.getlk		= fs_getlk,
+	.setlk		= fs_setlk,
+};
+
+static int ofd_lock(int fd, short type)
+{
+	struct flock fl = { .l_type = type, .l_whence = SEEK_SET };
+
+	return fcntl(fd, F_OFD_SETLK, &fl) ? errno : 0;
+}
+
+/* Try to lock through another open of the file. */
+static int try_lock(int fd)
+{
+	int err = ofd_lock(fd, F_WRLCK);
+
+	if (!err)
+		ofd_lock(fd, F_UNLCK);
+	return err;
+}
+
+/* The unlock after munmap() is not waited for, so give it some time. */
+static int wait_lock(int fd)
+{
+	int err, i;
+
+	for (i = 0; i < 100; i++) {
+		err = try_lock(fd);
+		if (err != EAGAIN)
+			break;
+		usleep(10000);
+	}
+	return err;
+}
+
+FIXTURE(ofd_lock)
+{
+	struct fuse_common_ctx ctx;
+	int fd;
+	int other;
+};
+
+FIXTURE_SETUP(ofd_lock)
+{
+	char path[MOUNTPOINT_SZ + sizeof(FILE_NAME)];
+	char err[MAX_ERR_MSG];
+
+	if (fs_setup(&fs_ops, &self->ctx, err))
+		SKIP(return, "%s", err);
+
+	snprintf(path, sizeof(path), "%s/%s", self->ctx.mountpoint, FILE_NAME);
+	self->fd = open(path, O_RDWR);
+	self->other = open(path, O_RDWR);
+}
+
+FIXTURE_TEARDOWN(ofd_lock)
+{
+	close(self->other);
+	fs_teardown(&self->ctx);
+}
+
+/* Not in the setup: a failure there skips the teardown. */
+static void take_lock(struct __test_metadata *_metadata,
+		      FIXTURE_DATA(ofd_lock) *self)
+{
+	EXPECT_GE(self->fd, 0);
+	EXPECT_GE(self->other, 0);
+	EXPECT_EQ(ofd_lock(self->fd, F_WRLCK), 0);
+	EXPECT_EQ(try_lock(self->other), EAGAIN);
+}
+
+TEST_F(ofd_lock, released_by_close)
+{
+	take_lock(_metadata, self);
+	close(self->fd);
+	EXPECT_EQ(try_lock(self->other), 0);
+}
+
+TEST_F(ofd_lock, held_until_last_close)
+{
+	int fd;
+
+	take_lock(_metadata, self);
+	fd = dup(self->fd);
+	close(self->fd);
+	EXPECT_EQ(try_lock(self->other), EAGAIN);
+	close(fd);
+	EXPECT_EQ(try_lock(self->other), 0);
+}
+
+TEST_F(ofd_lock, released_by_munmap)
+{
+	void *map;
+
+	take_lock(_metadata, self);
+	map = mmap(NULL, getpagesize(), PROT_READ, MAP_SHARED, self->fd, 0);
+	EXPECT_NE(map, MAP_FAILED);
+	close(self->fd);
+	EXPECT_EQ(try_lock(self->other), EAGAIN);
+	munmap(map, getpagesize());
+	EXPECT_EQ(wait_lock(self->other), 0);
+}
+
+TEST_HARNESS_MAIN
-- 
2.43.0

