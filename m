Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798181932;
	b=xRBGMFvhYRUmD2N5scRbFzrhSMoYQjxT0/WmQlcY3szBN0vN0j0yIDCUr+qdVwp8mOIN
	 K8Q1wNgi3gDOoODZJuP5llfq++sl4+3ynahpr5xlfzA6s6rdh5erN4yah2NSTA1X5ZQFF
	 jWABLNdFGtev+yAbUD6le6ICKX8Yd10wQpaI95X407SBn2R2trKMCXOecqLH2Q/SKXrAK
	 bLNLv8BCR7Xc7+4KNSjyujrQ+E0oZ4mMSupioo2aEIDL0sCcqas8JvPuJbNyirwcNM/3G
	 i+4lEQQ/IO/uv54zQsCZbZf31oWCmlnhwxMuUYQ8JwM3QmkAvixJ+Wef0KXy/pJQP2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YQditICdlNgF3WoDIzKNBMTFx8xo6U7f/4S0ZsC9XKs=;
	b=TARqVSr2cm9sQuzW+MyJq6L8ajvQU8NaPfTBd1JjQS5lssFG1Ga8rRaeOYQZF0OBK6fZ
	 LAh3dqYWAQ5pzDsbtJOZ8cRQG1Iu1JD919YygfPsjFf/sPG5kBH655AgXzlhvHVRGvRy/
	 MyPeICX/jQbODYMJMJiWssEkcjxVD68XmZeLVJfrYlGcDdny8I/r+n2bZPuMQ0XIVngXV
	 2nmOiOLCyX7uiU/WZvIeRdUz+1Z+FyiY9znOHG+MSuaEzAlM85LnlyWnb2tpVvYqnqnhP
	 ntx9fi3UmM9LdE+rJgCUuHjCpijUClW6+2gSt/HsIzVKgK0/Ak+3O/NFaVCbBkesl3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQh0a662;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F16606A321
	for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 06:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F16606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQh0a662
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38adaf3b69aso3548622eec.0
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 22:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798181931; x=1798786731; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQditICdlNgF3WoDIzKNBMTFx8xo6U7f/4S0ZsC9XKs=;
        b=MQh0a662uTZzEV0m0wtnvmI7uZYCxyAKQ1K3fPxJnT7JVa5Ts1dtF7D2VFpp1kmei3
         CXVCXvsAcRcJ3JVBcD+61HF7aAezgVBWdV32rafcdlnHWUHvXzqCd+X9JHn+KrdTCxZb
         rI+WJFI4gsDCc/ICB1DeiZCZY78ZGQ+TJ22OLElLCqTim8E6gwT/65QDPuR0in3aea/O
         SKm0b/EWsAtFRwEprBYsx9yZO/O2ZgERshu0QSCP5Axpj1jm2mUUrCEnLvV76hJAUsVn
         Cc7BlngqbTVY3IIbMJujrnh1LGz8Tq5dvahpG+kNqupeVObQ5R5lKw/SMbyDFzAGLP/W
         hgPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798181931; x=1798786731;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YQditICdlNgF3WoDIzKNBMTFx8xo6U7f/4S0ZsC9XKs=;
        b=uAQRstY85G3pLhejYQExsYpW1L8GBUuc6tRRdZuGldFCK927FeuYX3j9rWDQKBmf+R
         bV2KK/tmA7YExemfGoeqgUQi4F8q82srbX4JcI16lazCHgHh0Prf6m+JXmlwNvy9K5As
         RwWLQdVTqaaclZXyqJ77wZvwT0rDRCDFWtpVfVm/8/klPdtSTe8LJr+lr8qAoegCqQKk
         4UtB7HhHHcNtHMh4G2hkoKsf4Jqy65FCDJa/wdQpb8qVp8m91mioUdwgTjox5ZJByke4
         7llh9nu6W1fQdxGDb3sEQaH7ud1LvnAvXp4PLOMG4GANjReGGn62nI5qKC1CspEmaPnv
         WzxQ==
X-Forwarded-Encrypted: i=1; AL+hErFqTzfJJAiGoxc76prObVAY0RqGQ5Y89t1PhTSoYLNuZDeNrDf2m0rIQWhR+dV8sFC8MTmnal8pUDuToUqWR90=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+ux0vznMB8TOyC2KvzZXxVlUmcu78MC5xunuvB40FWzwOKNzs
	NkhXg8N1wDtfJppLAM1EtiXR6g3W0T8UAIXw0PXnknj8YvLwt2Y4UPZ3
X-Gm-Gg: AZFdTZf8A4/L47shb+sa5hZgOricpvB1CzuSAxf7aPzYnXC2NhucU0GPvHuF7wOjNKW
	GbMdeWXb8LdfmtwshjuxlDknhS3qiiC/tvdoGXtZkGk/+oNPIiUi52ZJPZOqQl8vr+VUrro6V/I
	VVItDLnctDcC5vWwLzq1WBr0mfUPqTkbFBjCZRcdINXH75PtxoFAqRab674QJxjJWjwRBTZFr23
	CLufK/xM3v8BTk4UESuZz3uCTDJmTr4/t5f0ytYvfF11nX+hU351QNXpQYPcm65BfYnFqusk69A
	QpaM2WP8G8WQrGqddZz2tPPCmjdttP35/rYe5JHO5RuN/xkU85nh6lNo+CUv0jb/wOaz3S9j+ow
	rsYgw7SVL8LdvVgFZvYNTo10/ZtTbjEuTa6hLqUgHYbC11xzPcNZNWmBDzzppIPodnBlC40uxN0
	4bBqQzCSYAHet7aTSVNl95FG4A8JvgSJsSYKIDQo2X2qwdcujh3xbePj1qbHyys4BEvGna4RjHH
	jNHWKs/jYQ8htIjoMLXhffVCTzDbk4RwUJzJdk5luN3Fzm8mFYaFfFDJxmUVHTvaZm49CRPx+Tt
	tBRcx66fjUvLpeiosadEp2bN856NgOZ1N1uHbsiVkjkZR0LBrUl5SoV9slwOPueDSwNaI11GJI1
	UqUjHo6FkaxTNUxgX/qqbotZ8vseF1c/48zxd+cc+MzDUzA==
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr11115436eec.22.1798181931130;
        Thu, 24 Dec 2026 22:58:51 -0800 (PST)
Received: from LAPTOP-NTHRMJ1N (dot1xs1355.14-192-19.wlan.ms.dendai.ac.jp. [133.14.197.75])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm57222872eec.17.2026.12.24.22.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 22:58:50 -0800 (PST)
From: JUCK-Kurohasu <rinkairinne2.28@gmail.com>
To: linux-unionfs@vger.kernel.org
Cc: miklos@szeredi.hu,
	amir73il@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	"JUCK (Kohei Shimo)" <rinkairinne2.28@gmail.com>
Subject: [PATCH v4 2/2] selftests: add overlayfs copy up inode identity test
Date: Fri, 25 Dec 2026 15:58:31 +0900
Message-ID: <20261225065831.1110-3-rinkairinne2.28@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261225065831.1110-1-rinkairinne2.28@gmail.com>
References: <20261225065831.1110-1-rinkairinne2.28@gmail.com>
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

From: "JUCK (Kohei Shimo)" <rinkairinne2.28@gmail.com>

Add a test that a file which was copied up is still one overlay inode,
both through a new hardlink and through the same name after its dentry
is evicted while the inode is pinned by an inotify watch, and that st_ino
does not change on copy up.

It covers the two common cases in which copy up stores a null origin file
handle: a mount made in a user namespace, and a ramfs lower, which has no
export operations, in the initial user namespace.  The ramfs tests run
with and without metacopy, and they also check a merge directory, which
is still found by its lower inode.

The user namespace tests also run without root.  The ramfs tests need
root and write /proc/sys/vm/drop_caches.
Signed-off-by: JUCK (Kohei Shimo) <rinkairinne2.28@gmail.com>
---
 .../filesystems/overlayfs/.gitignore          |   1 +
 .../selftests/filesystems/overlayfs/Makefile  |   2 +
 .../selftests/filesystems/overlayfs/config    |   5 +
 .../filesystems/overlayfs/copy_up_inode.c     | 319 ++++++++++++++++++
 4 files changed, 327 insertions(+)
 create mode 100644 tools/testing/selftests/filesystems/overlayfs/config
 create mode 100644 tools/testing/selftests/filesystems/overlayfs/copy_up_inode.c

diff --git a/tools/testing/selftests/filesystems/overlayfs/.gitignore b/tools/testing/selftests/filesystems/overlayfs/.gitignore
index b343cc4300..4b081ffc7b 100644
--- a/tools/testing/selftests/filesystems/overlayfs/.gitignore
+++ b/tools/testing/selftests/filesystems/overlayfs/.gitignore
@@ -3,3 +3,4 @@ dev_in_maps
 set_layers_via_fds
 idmapped_mounts
 automount_in_layer
+copy_up_inode
diff --git a/tools/testing/selftests/filesystems/overlayfs/Makefile b/tools/testing/selftests/filesystems/overlayfs/Makefile
index 382a59bda5..186bc76404 100644
--- a/tools/testing/selftests/filesystems/overlayfs/Makefile
+++ b/tools/testing/selftests/filesystems/overlayfs/Makefile
@@ -10,8 +10,10 @@ TEST_GEN_PROGS := dev_in_maps
 TEST_GEN_PROGS += set_layers_via_fds
 TEST_GEN_PROGS += idmapped_mounts
 TEST_GEN_PROGS += automount_in_layer
+TEST_GEN_PROGS += copy_up_inode
 
 include ../../lib.mk
 
 $(OUTPUT)/set_layers_via_fds: ../utils.c
 $(OUTPUT)/idmapped_mounts: ../utils.c
+$(OUTPUT)/copy_up_inode: ../utils.c
diff --git a/tools/testing/selftests/filesystems/overlayfs/config b/tools/testing/selftests/filesystems/overlayfs/config
new file mode 100644
index 0000000000..f83744b45a
--- /dev/null
+++ b/tools/testing/selftests/filesystems/overlayfs/config
@@ -0,0 +1,5 @@
+CONFIG_INOTIFY_USER=y
+CONFIG_OVERLAY_FS=y
+CONFIG_TMPFS=y
+CONFIG_TMPFS_XATTR=y
+CONFIG_USER_NS=y
diff --git a/tools/testing/selftests/filesystems/overlayfs/copy_up_inode.c b/tools/testing/selftests/filesystems/overlayfs/copy_up_inode.c
new file mode 100644
index 0000000000..68d76703b4
--- /dev/null
+++ b/tools/testing/selftests/filesystems/overlayfs/copy_up_inode.c
@@ -0,0 +1,319 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * A file that was copied up must still be one overlay inode, whatever name
+ * it is reached by: a new hardlink, or the same name after its dentry was
+ * evicted while the inode stays pinned (here by an inotify watch).  Two
+ * overlay inodes for one upper inode give the names different st_ino and
+ * separate flock() locks and inotify watches.
+ *
+ * This is easy to get wrong when the origin of the copy up cannot be
+ * decoded, so that a lookup of the upper only knows the upper inode: in a
+ * mount made in a user namespace, and with a lower fs that has no export
+ * operations (ramfs).  st_ino must not change on copy up in these mounts
+ * either.
+ *
+ * The tests that evict dentries write /proc/sys/vm/drop_caches.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <sched.h>
+#include <stdio.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/file.h>
+#include <sys/inotify.h>
+#include <sys/mount.h>
+#include <sys/stat.h>
+#include <sys/xattr.h>
+
+#include "kselftest_harness.h"
+#include "../wrappers.h"
+#include "../utils.h"
+
+/* Each test mounts its own tmpfs here, in a private mount namespace */
+#define BASE	"/tmp"
+
+static bool ovl_supported(void)
+{
+	int fd = sys_fsopen("overlay", 0);
+
+	if (fd < 0)
+		return false;
+	close(fd);
+	return true;
+}
+
+static int create_file(const char *path)
+{
+	int fd = open(path, O_WRONLY | O_CREAT | O_EXCL | O_CLOEXEC, 0644);
+
+	if (fd < 0)
+		return -1;
+	if (write(fd, "lower", 5) != 5) {
+		close(fd);
+		return -1;
+	}
+	return close(fd);
+}
+
+/*
+ * One pass of drop_caches only clears DCACHE_REFERENCED on a dentry that was
+ * used recently, so do three passes to evict it.
+ */
+static int drop_dentries(void)
+{
+	int fd, i;
+
+	sync();
+	fd = open("/proc/sys/vm/drop_caches", O_WRONLY | O_CLOEXEC);
+	if (fd < 0)
+		return -1;
+	for (i = 0; i < 3; i++) {
+		if (pwrite(fd, "2", 1, 0) != 1) {
+			close(fd);
+			return -1;
+		}
+	}
+	return close(fd);
+}
+
+static bool same_ino(const char *a, const char *b)
+{
+	struct stat sa, sb;
+
+	return !lstat(a, &sa) && !lstat(b, &sb) &&
+	       sa.st_dev == sb.st_dev && sa.st_ino == sb.st_ino;
+}
+
+/* An exclusive flock() through one name must block one through the other */
+static bool flock_conflicts(const char *a, const char *b)
+{
+	bool blocked = false;
+	int fa, fb;
+
+	fa = open(a, O_RDONLY | O_CLOEXEC);
+	fb = open(b, O_RDONLY | O_CLOEXEC);
+	if (fa >= 0 && fb >= 0 && !flock(fa, LOCK_EX | LOCK_NB))
+		blocked = flock(fb, LOCK_EX | LOCK_NB) == -1 &&
+			  errno == EWOULDBLOCK;
+	if (fa >= 0)
+		close(fa);
+	if (fb >= 0)
+		close(fb);
+	return blocked;
+}
+
+/* Overlay mounted in a user namespace, so the origin fh is null */
+FIXTURE(userns) {
+};
+
+FIXTURE_SETUP(userns)
+{
+	if (enter_userns())
+		SKIP(return, "cannot create a user namespace");
+	ASSERT_EQ(unshare(CLONE_NEWNS), 0);
+	/* fsopen() needs the privileges that the user namespace gives */
+	if (!ovl_supported())
+		SKIP(return, "test requires overlayfs");
+	if (mount("tmpfs", BASE, "tmpfs", 0, "mode=0755"))
+		SKIP(return, "cannot mount tmpfs: %s", strerror(errno));
+	ASSERT_EQ(mkdir(BASE "/l", 0755), 0);
+	ASSERT_EQ(mkdir(BASE "/u", 0755), 0);
+	ASSERT_EQ(mkdir(BASE "/w", 0755), 0);
+	ASSERT_EQ(mkdir(BASE "/m", 0755), 0);
+	ASSERT_EQ(create_file(BASE "/l/f"), 0);
+	ASSERT_EQ(symlink("target", BASE "/l/s"), 0);
+
+	if (mount("overlay", BASE "/m", "overlay", 0,
+		  "lowerdir=" BASE "/l,upperdir=" BASE "/u,workdir=" BASE "/w,userxattr"))
+		SKIP(return, "cannot mount overlayfs in a user namespace: %s",
+		     strerror(errno));
+}
+
+FIXTURE_TEARDOWN(userns)
+{
+}
+
+TEST_F(userns, hardlink_of_copied_up_file)
+{
+	/* link() copies up f */
+	ASSERT_EQ(link(BASE "/m/f", BASE "/m/h"), 0);
+	EXPECT_TRUE(same_ino(BASE "/m/f", BASE "/m/h"));
+	EXPECT_TRUE(flock_conflicts(BASE "/m/f", BASE "/m/h"));
+}
+
+TEST_F(userns, hardlink_of_copied_up_symlink)
+{
+	/* a symlink is copied up through the workdir, not with O_TMPFILE */
+	ASSERT_EQ(link(BASE "/m/s", BASE "/m/s2"), 0);
+	EXPECT_TRUE(same_ino(BASE "/m/s", BASE "/m/s2"));
+}
+
+TEST_F(userns, const_ino_on_copy_up)
+{
+	struct stat before, after;
+	int fd;
+
+	fd = open(BASE "/m/f", O_RDONLY | O_CLOEXEC);
+	ASSERT_GE(fd, 0);
+	ASSERT_EQ(fstat(fd, &before), 0);
+	ASSERT_EQ(chmod(BASE "/m/f", 0600), 0);
+	ASSERT_EQ(access(BASE "/u/f", F_OK), 0);
+	ASSERT_EQ(fstat(fd, &after), 0);
+	EXPECT_EQ(before.st_dev, after.st_dev);
+	EXPECT_EQ(before.st_ino, after.st_ino);
+	close(fd);
+}
+
+/*
+ * Overlay mounted in the initial user namespace on a ramfs lower, which has
+ * no export operations, so the origin fh is null here too.
+ */
+FIXTURE(nofh) {
+	int in;
+};
+
+FIXTURE_VARIANT(nofh) {
+	const char *opts;
+	bool metacopy;
+};
+
+FIXTURE_VARIANT_ADD(nofh, full) {
+	.opts = "metacopy=off",
+};
+
+FIXTURE_VARIANT_ADD(nofh, metacopy) {
+	.opts = "metacopy=on,redirect_dir=on",
+	.metacopy = true,
+};
+
+FIXTURE_SETUP(nofh)
+{
+	char opts[256];
+
+	if (geteuid())
+		SKIP(return, "test requires root");
+	if (!ovl_supported())
+		SKIP(return, "test requires overlayfs");
+	self->in = inotify_init1(IN_CLOEXEC);
+	if (self->in < 0)
+		SKIP(return, "test requires inotify: %s", strerror(errno));
+
+	ASSERT_EQ(unshare(CLONE_NEWNS), 0);
+	ASSERT_EQ(mount("", "/", NULL, MS_REC | MS_PRIVATE, NULL), 0);
+	if (mount("tmpfs", BASE, "tmpfs", 0, "mode=0755"))
+		SKIP(return, "cannot mount tmpfs: %s", strerror(errno));
+	ASSERT_EQ(mkdir(BASE "/l", 0755), 0);
+	ASSERT_EQ(mkdir(BASE "/u", 0755), 0);
+	ASSERT_EQ(mkdir(BASE "/w", 0755), 0);
+	ASSERT_EQ(mkdir(BASE "/m", 0755), 0);
+	ASSERT_EQ(mount("ramfs", BASE "/l", "ramfs", 0, "mode=0755"), 0);
+	ASSERT_EQ(create_file(BASE "/l/f"), 0);
+	ASSERT_EQ(mkdir(BASE "/l/d", 0755), 0);
+	ASSERT_EQ(create_file(BASE "/l/d/inner"), 0);
+
+	snprintf(opts, sizeof(opts),
+		 "lowerdir=" BASE "/l,upperdir=" BASE "/u,workdir=" BASE "/w,%s",
+		 variant->opts);
+	ASSERT_EQ(mount("overlay", BASE "/m", "overlay", 0, opts), 0);
+
+	/* overlayfs falls back to metacopy=off if upper has no xattr support */
+	if (variant->metacopy) {
+		ASSERT_EQ(create_file(BASE "/l/probe"), 0);
+		ASSERT_EQ(chmod(BASE "/m/probe", 0600), 0);
+		if (getxattr(BASE "/u/probe", "trusted.overlay.metacopy",
+			     NULL, 0) < 0)
+			SKIP(return, "no metacopy: %s", strerror(errno));
+	}
+}
+
+FIXTURE_TEARDOWN(nofh)
+{
+	close(self->in);
+}
+
+TEST_F(nofh, hardlink_of_copied_up_file)
+{
+	int wd_f, wd_h;
+
+	wd_f = inotify_add_watch(self->in, BASE "/m/f", IN_ATTRIB);
+	ASSERT_GE(wd_f, 0);
+	/* link() copies up f */
+	ASSERT_EQ(link(BASE "/m/f", BASE "/m/h"), 0);
+	EXPECT_TRUE(same_ino(BASE "/m/f", BASE "/m/h"));
+	EXPECT_TRUE(flock_conflicts(BASE "/m/f", BASE "/m/h"));
+	wd_h = inotify_add_watch(self->in, BASE "/m/h", IN_ATTRIB);
+	EXPECT_EQ(wd_f, wd_h);
+}
+
+TEST_F(nofh, copied_up_file_after_dentry_eviction)
+{
+	int wd1, wd2;
+
+	wd1 = inotify_add_watch(self->in, BASE "/m/f", IN_ATTRIB);
+	ASSERT_GE(wd1, 0);
+	ASSERT_EQ(chmod(BASE "/m/f", 0600), 0);
+	ASSERT_EQ(drop_dentries(), 0);
+
+	wd2 = inotify_add_watch(self->in, BASE "/m/f", IN_ATTRIB);
+	EXPECT_EQ(wd1, wd2);
+}
+
+TEST_F(nofh, copied_up_dir_after_dentry_eviction)
+{
+	int wd1, wd2;
+
+	wd1 = inotify_add_watch(self->in, BASE "/m/d", IN_ATTRIB);
+	ASSERT_GE(wd1, 0);
+	ASSERT_EQ(chmod(BASE "/m/d", 0700), 0);
+	ASSERT_EQ(drop_dentries(), 0);
+
+	wd2 = inotify_add_watch(self->in, BASE "/m/d", IN_ATTRIB);
+	EXPECT_EQ(wd1, wd2);
+}
+
+/* With metacopy, the data is copied up after the inode was copied up */
+TEST_F(nofh, data_copy_up_after_dentry_eviction)
+{
+	int fd, wd1, wd2;
+
+	wd1 = inotify_add_watch(self->in, BASE "/m/f", IN_ATTRIB);
+	ASSERT_GE(wd1, 0);
+	ASSERT_EQ(link(BASE "/m/f", BASE "/m/h"), 0);
+	fd = open(BASE "/m/f", O_WRONLY | O_CLOEXEC);
+	ASSERT_GE(fd, 0);
+	close(fd);
+	ASSERT_LT(getxattr(BASE "/u/f", "trusted.overlay.metacopy", NULL, 0), 0);
+	ASSERT_EQ(drop_dentries(), 0);
+
+	wd2 = inotify_add_watch(self->in, BASE "/m/f", IN_ATTRIB);
+	EXPECT_EQ(wd1, wd2);
+	EXPECT_TRUE(same_ino(BASE "/m/f", BASE "/m/h"));
+}
+
+TEST_F(nofh, const_ino_on_copy_up)
+{
+	struct stat before, after;
+	int fd, wfd;
+
+	fd = open(BASE "/m/f", O_RDONLY | O_CLOEXEC);
+	ASSERT_GE(fd, 0);
+	ASSERT_EQ(fstat(fd, &before), 0);
+
+	ASSERT_EQ(chmod(BASE "/m/f", 0600), 0);
+	ASSERT_EQ(access(BASE "/u/f", F_OK), 0);
+	ASSERT_EQ(fstat(fd, &after), 0);
+	EXPECT_EQ(before.st_dev, after.st_dev);
+	EXPECT_EQ(before.st_ino, after.st_ino);
+
+	wfd = open(BASE "/m/f", O_WRONLY | O_CLOEXEC);
+	ASSERT_GE(wfd, 0);
+	close(wfd);
+	ASSERT_EQ(fstat(fd, &after), 0);
+	EXPECT_EQ(before.st_dev, after.st_dev);
+	EXPECT_EQ(before.st_ino, after.st_ino);
+	close(fd);
+}
+
+TEST_HARNESS_MAIN
