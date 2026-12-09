Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828040;
	b=bXHlocgAX6ZDEKiGyyFGHfOYZXjCfcUaDYJv1lCgxNnvsLG+pXvRGY+1fFsvv5HaWZG0
	 kdTrBpN6Z8CEygj/7QqweM9dhjDs5uwJmbFQZs7kj/YP0SFes3OZSE8ZgkNHIMgxAEjbj
	 Ry5zVYtYrkTsQPwNNTvx3itTZVAIdNlbdZM39Xf1jm6Sq4fMDzLXtOhDDGkuGd34m7PAj
	 DvDNskN/4NXDm9FFrNQagZC7br/GnXx4eRu2LvbiLFDV8fmqMn+zhnnPkxGYZxXR285xp
	 8MIOtpsUbfki9MujrA3PWPMmTKP55yhE76APfst6urwf5dleCddnRYR4xPfFgHA/NLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F1k/F9dHPjIXym0VnqSSxl77Uo5SS5q7x6C6jwfYZ2E=;
	b=LzKK4vZIknvm3+h4PScUkxnuW94hRFgq9SyZwD4ksUZgBNmZKnnOdO/Zz3ITe+rw/o0v
	 flx71AYToqZmA5GkPeIVQUEdAr443oPRGRKA554kEUz4RqT53pt0T7cWDfLwF2bG3dk1Q
	 RtOrHK15bjGUzlcHyf5f0JU47f2hBuobiTbVvfTOmQFWaDtbZ2gotYmV2E3AWXBCPYNCz
	 +t2y3UvnOhWkfmbzFfWrpqx5gc/k0MFuhYfphu6ARwtA4nHb6a9uNfqvow3S84aPbJLfY
	 aK9qZaMcvCA0hAxNdwCLflnXZxXoE9qpLkFFGdBroyi98t8SrreaBYN4lmoxwlr7fpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SsBo5TLg;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E22760A5BE2
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 14:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E22760A5BE2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SsBo5TLg
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1244937a12.2
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 06:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796828038; x=1797432838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F1k/F9dHPjIXym0VnqSSxl77Uo5SS5q7x6C6jwfYZ2E=;
        b=SsBo5TLgiFilc8r7TtjGCVcU5TUDPNKXbRClqXdzYJA2UhZTUZTBCuMOHKggRvFmz/
         HHLzpotqnDm6u50uDUeiV/O9MlBb9RvHb5jD87yiGiYKDVAqhWJD9JGxUTP3PbFuZVFB
         tAk7BX7t+kcvNrxOgf1n1tjf3R4VgNfiGhQyVzba/D59RMDPC7YC3WCZUrhFdjmtxDjY
         Qg+2bVHnjGYWhtS+DqSXzl8mt0ibxhkVJ7Fnog9BMCd0v+lW/s/DPB9bM0O6JEccAzQX
         QhOZQbQE55OOhh4nTgHRT+lYsvU66z5czI7kIvKqLO4KJwCERdNVumucWFlTdsTSIGdJ
         9oYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828038; x=1797432838;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F1k/F9dHPjIXym0VnqSSxl77Uo5SS5q7x6C6jwfYZ2E=;
        b=iWZWyvw5Cvzgw5HOrcuI5TgzhN4OXR3vgyjf3DvF9D1sSYrWplhDVPK6M3a7mXQ48v
         igzZq/u/YucUmQTiCudvqbrkY9pkVcQVLHgn4TqXgK1d9GWkt9oo8FiofNFOyopW5fuf
         IZ2eoYFk/pTIVtuRFRCCYf3H5UgNmFLG106kdJw5m/RZU6yJ5LDbll0/os+t8NJCrYAP
         fTwUoaFSQI9K+lbCfluyA1XGr4jRILyNxcSHpK7JFG5DQkUs2jDPtyFyFMhzZwT47KI+
         Bf47R1IH5L5+seqP13y5jseYRnD4L89tev7rOZ41G9TEi4+Oc1CxporlsqSMAbkdxr+4
         2Qgg==
X-Forwarded-Encrypted: i=1; AL+hErFp1YhuMWOd5c4EeGRIdgsm8sAnxlGULqQV5QnlB6l2/1bUKv8bZmECIIR/Dmh7iG6PlvJbbOtrnZyioxGoKkU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9nDzswh+16xZ+/QxTlEBVEhZbcgqtxu6C9zfdtCs8Ie3bgrH7
	zFcwKNZsA2uhfbcP/znR7x1/ojGEtjNIjkbqb3/1lqfp1rMy4oSicdsvrUbgBz8AUrKz
X-Gm-Gg: AZFdTZez2LzsDxW7eb99lH4Ap/G2SAfcm47obsbtHD/OmwJoR0Lpn3m3tZ1zBAn/OfC
	P3cSmTkfiWra2UWjjWeM0x1UCFZrW2hunZvFGL7D4RCjisjdX7KX4rWQYKrL0YEp7zloYhbO2om
	63B0x66QuE2siL7/i62+TchLCY+iHsHyz36pB6k4zLgjejUZLpAPgHlFOo7L9Xd7/cvgz87NFCV
	1zAcQ4P2URfwZdWotdAYK8W6mkgr5a8mK2yrNIu3yXlKhvLWPBICyNuqeWloAASojSmnsBybfW2
	uq65WAiaCLV7BQhl+1JUmcx9fQ+wmKAfrdsS3qam1VFOn2pDHWdVR7eQQ8F/XUJCj3f4srAwHcC
	fYZgmyARMCAZueEz8JFfUGWCaxijd5F9uUeSKI+pa02xAwoVVEkgGymYrO77xaztyMlFNQBpZOF
	BoUhsj8Oyx4kGgFKFWMfs7FAKKSTUQb/VqQTtqKoAtxPeh4X7pXr4vumnOjatLo2Fxc7x4vETB+
	kDASrrDRghg3l+Lzt1qtySTNKynh7u2XmvkfCyYO9mxf0FqCjoLEHdkK3iicVOXFrcIgEOOEhy7
	Cb9NHTdsvdzIxJyhXkuQNqo8CSx/ixr/atRQ51SMi/qQQELRqzJxLEcvD9SVvui9pXE5GOczYYx
	ZgKI=
X-Received: by 2002:a05:6402:13c2:b0:6bb:a927:6761 with SMTP id 4fb4d7f45d1cf-6be65f6ea56mr1574386a12.26.1796828038024;
        Wed, 09 Dec 2026 06:53:58 -0800 (PST)
Received: from alex-t14g7.localdomain (tmo-084-240.customers.d1-online.com. [80.187.84.240])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e25416sm780299a12.1.2026.12.09.06.53.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:57 -0800 (PST)
From: Alexander Mikhalitsyn <alex@amutable.com>
To: brauner@kernel.org
Cc: josef@toxicpanda.com,
	stgraber@stgraber.org,
	linux-fsdevel@vger.kernel.org,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Seth Forshee <sforshee@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Shuah Khan <shuah@kernel.org>,
	Serge Hallyn <serge@hallyn.com>,
	Natasha Klaus <natalie.klaus@runtimeverification.com>,
	"Eric W. Biederman" <ebiederm@xmission.com>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 3/3] selftests/namespaces: add tests for IDs unmapped in the owning user namespace
Date: Wed,  9 Dec 2026 15:52:03 +0100
Message-ID: <20261209145227.114323-4-alex@amutable.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209145227.114323-1-alex@amutable.com>
References: <20261209145227.114323-1-alex@amutable.com>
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

Check that tmpfs, POSIX mqueue, SysV IPC and user namespace creation
refuse IDs the owning user namespace does not map, and that chown() and
IPC_SET refuse to set such IDs.

Signed-off-by: Alexander Mikhalitsyn <alex@amutable.com>
---
 tools/testing/selftests/namespaces/.gitignore |   1 +
 tools/testing/selftests/namespaces/Makefile   |   3 +-
 .../selftests/namespaces/unmapped_ids_test.c  | 332 ++++++++++++++++++
 3 files changed, 335 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/namespaces/unmapped_ids_test.c

diff --git a/tools/testing/selftests/namespaces/.gitignore b/tools/testing/selftests/namespaces/.gitignore
index 43903588ff13..3a76bbdebac2 100644
--- a/tools/testing/selftests/namespaces/.gitignore
+++ b/tools/testing/selftests/namespaces/.gitignore
@@ -12,3 +12,4 @@ listns_pagination_bug
 regression_pidfd_setns_test
 uid_map_range_test
 userns_chroot_test
+unmapped_ids_test
diff --git a/tools/testing/selftests/namespaces/Makefile b/tools/testing/selftests/namespaces/Makefile
index b5f74e1d8d60..a57302281b0f 100644
--- a/tools/testing/selftests/namespaces/Makefile
+++ b/tools/testing/selftests/namespaces/Makefile
@@ -15,7 +15,8 @@ TEST_GEN_PROGS := nsid_test \
 		  listns_pagination_bug \
 		  regression_pidfd_setns_test \
 		  uid_map_range_test \
-		  userns_chroot_test
+		  userns_chroot_test \
+		  unmapped_ids_test
 
 include ../lib.mk
 
diff --git a/tools/testing/selftests/namespaces/unmapped_ids_test.c b/tools/testing/selftests/namespaces/unmapped_ids_test.c
new file mode 100644
index 000000000000..2837b6563222
--- /dev/null
+++ b/tools/testing/selftests/namespaces/unmapped_ids_test.c
@@ -0,0 +1,332 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * An object only gets ids that are mapped in the user namespace that owns
+ * it: sb->s_user_ns for an inode, ipc_ns->user_ns for an ipc object, the
+ * parent for a user namespace. Otherwise root of that user namespace would
+ * see an owner it has no number for.
+ *
+ * A task that has just made a user namespace has no mapping for its own
+ * euid/egid in it until uid_map/gid_map are written. Each test below tries
+ * to make an object then, which must fail, and again once the ids are
+ * mapped, which must work. That needs no privilege.
+ *
+ * Changing the ids of an existing object to unmapped ones can't be tested
+ * that way: a task with no mapping has no valid ids to pass to chown() or
+ * IPC_SET. The "outsider" tests do it as root of the parent user
+ * namespace, which can name ids the owning user namespace does not map.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <sched.h>
+#include <stdio.h>
+#include <string.h>
+#include <sys/ipc.h>
+#include <sys/mount.h>
+#include <sys/msg.h>
+#include <sys/sem.h>
+#include <sys/shm.h>
+#include <sys/stat.h>
+#include <sys/syscall.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include "../kselftest_harness.h"
+
+/* Who owns the user namespace of the outsider tests, as the host sees it. */
+#define OUTSIDER_NS_ROOT 4242
+
+static int write_file(const char *path, const char *buf)
+{
+	ssize_t len = strlen(buf);
+	ssize_t ret;
+	int fd;
+
+	fd = open(path, O_WRONLY | O_CLOEXEC);
+	if (fd < 0)
+		return -errno;
+	ret = write(fd, buf, len);
+	if (ret < 0)
+		ret = -errno;
+	close(fd);
+	if (ret < 0)
+		return ret;
+	return ret == len ? 0 : -EIO;
+}
+
+/* Map uid/gid 0 of the user namespace of @pid to @uid/@gid. */
+static int map_ids(pid_t pid, uid_t uid, gid_t gid)
+{
+	char path[64], map[64];
+	int ret;
+
+	snprintf(path, sizeof(path), "/proc/%d/setgroups", pid);
+	ret = write_file(path, "deny");
+	if (ret)
+		return ret;
+	snprintf(path, sizeof(path), "/proc/%d/uid_map", pid);
+	snprintf(map, sizeof(map), "0 %u 1", uid);
+	ret = write_file(path, map);
+	if (ret)
+		return ret;
+	snprintf(path, sizeof(path), "/proc/%d/gid_map", pid);
+	snprintf(map, sizeof(map), "0 %u 1", gid);
+	return write_file(path, map);
+}
+
+/*
+ * Make a user namespace, and the namespaces of @flags owned by it, in which
+ * our euid/egid are not mapped. map_self() maps them later.
+ */
+static int unmapped(int flags, uid_t *uid, gid_t *gid)
+{
+	*uid = geteuid();
+	*gid = getegid();
+	if (unshare(CLONE_NEWUSER | flags))
+		return -errno;
+	return 0;
+}
+
+static int map_self(uid_t uid, gid_t gid)
+{
+	return map_ids(getpid(), uid, gid);
+}
+
+#define SKIP_UNLESS_UNSHARED(ret, what)					\
+	do {								\
+		if (ret)						\
+			SKIP(return, "cannot unshare %s: %s", what,	\
+			     strerror(-(ret)));				\
+	} while (0)
+
+/* Does @call fail with @err? */
+#define EXPECT_FAILS(err, call)						\
+	do {								\
+		errno = 0;						\
+		EXPECT_EQ(-1, (long)(call));				\
+		EXPECT_EQ(err, errno);					\
+	} while (0)
+
+TEST(user_namespace)
+{
+	uid_t uid;
+	gid_t gid;
+
+	SKIP_UNLESS_UNSHARED(unmapped(0, &uid, &gid), "a user namespace");
+
+	/* The creator of a user namespace needs a mapping in its parent. */
+	EXPECT_FAILS(EPERM, unshare(CLONE_NEWUSER));
+
+	ASSERT_EQ(0, map_self(uid, gid));
+	EXPECT_EQ(0, unshare(CLONE_NEWUSER));
+}
+
+TEST(tmpfs)
+{
+	uid_t uid;
+	gid_t gid;
+	int ret;
+
+	SKIP_UNLESS_UNSHARED(unmapped(CLONE_NEWNS, &uid, &gid),
+			     "user and mount namespaces");
+	ASSERT_EQ(0, mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL));
+	ret = mount("tmpfs", "/tmp", "tmpfs", 0, NULL);
+	if (ret)
+		SKIP(return, "cannot mount tmpfs: %s", strerror(errno));
+
+	EXPECT_FAILS(EOVERFLOW, open("/tmp/file", O_CREAT | O_WRONLY, 0600));
+	EXPECT_FAILS(EOVERFLOW, mkdir("/tmp/dir", 0700));
+
+	ASSERT_EQ(0, map_self(uid, gid));
+	ret = open("/tmp/file", O_CREAT | O_WRONLY, 0600);
+	EXPECT_LE(0, ret);
+	close(ret);
+	EXPECT_EQ(0, mkdir("/tmp/dir", 0700));
+}
+
+TEST(posix_mqueue)
+{
+	struct mq_attr { long flags, maxmsg, msgsize, curmsgs, pad[4]; } attr = {
+		.maxmsg = 1,
+		.msgsize = 8,
+	};
+	uid_t uid;
+	gid_t gid;
+	int fd;
+
+	SKIP_UNLESS_UNSHARED(unmapped(CLONE_NEWIPC, &uid, &gid),
+			     "user and ipc namespaces");
+	errno = 0;
+	fd = syscall(__NR_mq_open, "q", O_CREAT | O_RDWR, 0600, &attr);
+	if (fd < 0 && errno == ENOSYS)
+		SKIP(return, "no POSIX message queues");
+
+	/* A file on the mqueue filesystem of the ipc namespace. */
+	EXPECT_EQ(-1, fd);
+	EXPECT_EQ(EOVERFLOW, errno);
+
+	ASSERT_EQ(0, map_self(uid, gid));
+	fd = syscall(__NR_mq_open, "q", O_CREAT | O_RDWR, 0600, &attr);
+	EXPECT_LE(0, fd);
+	close(fd);
+}
+
+TEST(sysv_ipc)
+{
+	uid_t uid;
+	gid_t gid;
+	int id;
+
+	SKIP_UNLESS_UNSHARED(unmapped(CLONE_NEWIPC, &uid, &gid),
+			     "user and ipc namespaces");
+	errno = 0;
+	id = msgget(IPC_PRIVATE, IPC_CREAT | 0600);
+	if (id < 0 && errno == ENOSYS)
+		SKIP(return, "no System V IPC");
+
+	EXPECT_EQ(-1, id);
+	EXPECT_EQ(EOVERFLOW, errno);
+	EXPECT_FAILS(EOVERFLOW, msgget(1, IPC_CREAT | 0600));
+	EXPECT_FAILS(EOVERFLOW, semget(IPC_PRIVATE, 1, IPC_CREAT | 0600));
+	EXPECT_FAILS(EOVERFLOW, shmget(IPC_PRIVATE, 4096, IPC_CREAT | 0600));
+
+	/* The ipc namespace goes with the test, and these with it. */
+	ASSERT_EQ(0, map_self(uid, gid));
+	EXPECT_LE(0, msgget(IPC_PRIVATE, IPC_CREAT | 0600));
+	EXPECT_LE(0, msgget(1, IPC_CREAT | 0600));
+	EXPECT_LE(0, semget(IPC_PRIVATE, 1, IPC_CREAT | 0600));
+	EXPECT_LE(0, shmget(IPC_PRIVATE, 4096, IPC_CREAT | 0600));
+}
+
+/*
+ * A child in user, ipc and mount namespaces whose uid/gid 0 is
+ * OUTSIDER_NS_ROOT on the host, so that uid/gid 0 of the host, the test, is
+ * not mapped there. The child, as root of it, made a message queue and a
+ * file on a tmpfs, and waits until the test is done.
+ */
+FIXTURE(outsider) {
+	pid_t pid;
+	int done;		/* closed when the test is done */
+	int msqid;
+	char file[64];		/* the child's file, from here */
+};
+
+static void outsider_child(int ready, int maps_done, int done)
+{
+	int msqid, fd;
+	char c;
+
+	if (unshare(CLONE_NEWUSER | CLONE_NEWIPC | CLONE_NEWNS))
+		_exit(1);
+	if (write(ready, &c, 1) != 1 || read(maps_done, &c, 1) != 1)
+		_exit(2);
+	if (setresgid(0, 0, 0) || setresuid(0, 0, 0))
+		_exit(3);
+	if (mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL) ||
+	    mount("tmpfs", "/tmp", "tmpfs", 0, NULL))
+		_exit(4);
+	fd = open("/tmp/file", O_CREAT | O_WRONLY, 0600);
+	if (fd < 0)
+		_exit(5);
+	close(fd);
+	msqid = msgget(IPC_PRIVATE, IPC_CREAT | 0600);
+	if (write(ready, &msqid, sizeof(msqid)) != sizeof(msqid))
+		_exit(6);
+	read(done, &c, 1);
+	_exit(0);
+}
+
+FIXTURE_SETUP(outsider)
+{
+	int ready[2], maps_done[2], done[2];
+	char path[64], c;
+	int fd;
+
+	self->pid = -1;
+	self->done = -1;
+	if (geteuid())
+		SKIP(return, "needs root");
+
+	ASSERT_EQ(0, pipe(ready));
+	ASSERT_EQ(0, pipe(maps_done));
+	ASSERT_EQ(0, pipe(done));
+	self->pid = fork();
+	ASSERT_LE(0, self->pid);
+	if (!self->pid) {
+		close(ready[0]);
+		close(maps_done[1]);
+		close(done[1]);
+		outsider_child(ready[1], maps_done[0], done[0]);
+	}
+	close(ready[1]);
+	close(maps_done[0]);
+	close(done[0]);
+	self->done = done[1];
+
+	ASSERT_EQ(1, read(ready[0], &c, 1));
+	ASSERT_EQ(0, map_ids(self->pid, OUTSIDER_NS_ROOT, OUTSIDER_NS_ROOT));
+	ASSERT_EQ(1, write(maps_done[1], &c, 1));
+	ASSERT_EQ(sizeof(self->msqid),
+		  read(ready[0], &self->msqid, sizeof(self->msqid)));
+	close(ready[0]);
+	close(maps_done[1]);
+
+	snprintf(self->file, sizeof(self->file), "/proc/%d/root/tmp/file",
+		 self->pid);
+	snprintf(path, sizeof(path), "/proc/%d/ns/ipc", self->pid);
+	fd = open(path, O_RDONLY | O_CLOEXEC);
+	ASSERT_LE(0, fd);
+	ASSERT_EQ(0, setns(fd, CLONE_NEWIPC));
+	close(fd);
+}
+
+FIXTURE_TEARDOWN(outsider)
+{
+	if (self->done >= 0)
+		close(self->done);
+	if (self->pid > 0)
+		waitpid(self->pid, NULL, 0);
+}
+
+TEST_F(outsider, sysv_ipc_create)
+{
+	EXPECT_FAILS(EOVERFLOW, msgget(IPC_PRIVATE, IPC_CREAT | 0600));
+	EXPECT_FAILS(EOVERFLOW, semget(IPC_PRIVATE, 1, IPC_CREAT | 0600));
+	EXPECT_FAILS(EOVERFLOW, shmget(IPC_PRIVATE, 4096, IPC_CREAT | 0600));
+}
+
+static int msq_set_ids(int msqid, uid_t uid, gid_t gid)
+{
+	struct msqid_ds ds;
+
+	if (msgctl(msqid, IPC_STAT, &ds))
+		return -1;
+	ds.msg_perm.uid = uid;
+	ds.msg_perm.gid = gid;
+	return msgctl(msqid, IPC_SET, &ds);
+}
+
+TEST_F(outsider, sysv_ipc_set)
+{
+	struct msqid_ds ds;
+
+	ASSERT_LE(0, self->msqid);
+	EXPECT_FAILS(EOVERFLOW, msq_set_ids(self->msqid, 0, 0));
+	EXPECT_FAILS(EOVERFLOW, msq_set_ids(self->msqid, 0, OUTSIDER_NS_ROOT));
+	EXPECT_FAILS(EOVERFLOW, msq_set_ids(self->msqid, OUTSIDER_NS_ROOT, 0));
+	EXPECT_EQ(0, msq_set_ids(self->msqid, OUTSIDER_NS_ROOT,
+				 OUTSIDER_NS_ROOT));
+
+	ASSERT_EQ(0, msgctl(self->msqid, IPC_STAT, &ds));
+	EXPECT_EQ(OUTSIDER_NS_ROOT, ds.msg_perm.uid);
+	EXPECT_EQ(OUTSIDER_NS_ROOT, ds.msg_perm.gid);
+}
+
+TEST_F(outsider, tmpfs_chown)
+{
+	EXPECT_FAILS(EOVERFLOW, chown(self->file, 0, 0));
+	EXPECT_FAILS(EOVERFLOW, chown(self->file, 0, OUTSIDER_NS_ROOT));
+	EXPECT_FAILS(EOVERFLOW, chown(self->file, OUTSIDER_NS_ROOT, 0));
+	EXPECT_EQ(0, chown(self->file, OUTSIDER_NS_ROOT, OUTSIDER_NS_ROOT));
+}
+
+TEST_HARNESS_MAIN
-- 
2.47.3

