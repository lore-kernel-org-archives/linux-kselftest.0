Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798193616;
	b=W0zOuEXjh0UMcoLUR5PnM2xfSWJIqv0pJ/ryqNhCwsLxOBUT3G+Fv7dEtKsfRpRPnkP/
	 tXWQNJGaWmRgOCRf/hSRQTZct30bb59WVkPBK1vnP87FivqVCjmE4a3eURkGrqeEq6OhH
	 kGtrrnwQJSwvzA8a5JE75TfAiSGUjv8LfBbxdO85X+jvfmAFIuqaj1oe9BEhSpYwP8wdv
	 oA1wWwm0ZL+TvSmsGYV0IepYSXjJsJ80UEuzPInoGOXG5RnYD/KZXtQYNahIBrJx8bAg4
	 mX8ALWEdi8wkIRL8sXeQlM4Z/34okDe3AkJiILG2n+201B4yFCQ9yfZYXiIcfzye5Kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798193616;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=8gLFSmEH1EFmGb5VTdW1Ng9awEuVBmahLLdEosH9V3U=;
	b=hh2lNRFjl23JKPaHf/KViOyYYX74pGyqcpXo+jsMNQL93wXyL3Y6cB7RUFfuyTxei+F4
	 kKo6a23v1vKhr1aRTFck+NUMJZrQSaU9OsXoeMJHT7iLBSGZdkR2+1A283qd7iWoq6VwX
	 3HNA8F3ZevPYaV3xCSZoDrp496tWP3C6j6Hf2jceWSF2Tl1h5EqX30zJODDYwlKY03v1b
	 jSFYueFMOEcPoioVTlrprpAHtrsSXcvk4fjSuzkvlbh99eAcMYyqyF6xCWGqfepBLEMR9
	 jQ7Fa1xlOI+Z5Q/7wvcH3eimuhr9aZZNN+yEjZKBM1RS/BJ6djwY7OPv6TH8LspF94w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=DDFaf9QQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC8A606A31F;
	Fri, 25 Dec 2026 10:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AC8A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=DDFaf9QQ
ARC-Seal: i=1; a=rsa-sha256; t=1798193606; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=UT2h2QjG9dx31Hdc+5/3G873xGog/ehq2I3tgCMyKqT8KppdGYFr/2PRD+mE7UwjpoKpK1haMVvarh2a0uB0ryWXm5hvi8Sx9OlCGCjvX2Aur0ygHUod7I9Ro3O/RLvTBJUE/MrOICH8ufZGBjnxxktIQGdL0gn37aMURgzfQvU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798193606; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=8gLFSmEH1EFmGb5VTdW1Ng9awEuVBmahLLdEosH9V3U=; 
	b=oC2BZ2kYqid1F8fWkMfsGrRS8ACKfA7yndCtlC/37nCkZrDgRYv4D379tsdkhb/x9hJHF0HLSydk1heFHKejhpvrTkKUYowgsoOZpakmoCqbaXJTbYsOkcYVFPXlf4LE6X4VczFBZ7Pa7UptKcHsCwhYcKx3A8tPzaSGsvxCkE0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=DDFaf9QQLl+TnI2xpU4mBNHTEmr8SpfP1dI2Uy+wU8JSMlHOMe2oAhdF4svqKHefgKa3A8VGJ/l1pia34SV3gRc9ngdqXtvj9aC75dRuuqoG/SHh41CpPbIZmcLabsBAdJGOPOYmXMHkLDVx2AKidt5RQSkM0+4CCLXqo0+DiGY=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=8gLFSmEH1EFmGb5VTdW1Ng9awEuVBmahLLdEosH9V3U=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798193604212939.5897281928529;
	Fri, 25 Dec 2026 02:13:24 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: Jeff Layton <jlayton@kernel.org>,
	fuse-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 1/2] fuse: unlock OFD locks on last close
Date: Fri, 25 Dec 2026 02:13:17 -0800
Message-ID: <20261225101318.36967-2-laveeshb@laveeshbansal.com>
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

An OFD lock stays held on a FUSE_POSIX_LOCKS server after the last
close. The VFS only unlocks if it has a local record of the lock and
FUSE keeps none.

Unlock in ->flush() on the last close and wait for it. Otherwise unlock
before RELEASE. An ordinary unlock needs no server change. Derive the
OFD owner ID from ff->kh as the struct file address can be reused while
an unlock is in flight. A server now sees different owner IDs for the
flock and OFD locks of one file.

Fixes: 5d50ffd7c31d ("locks: add new fcntl cmd values for handling file private locks")
Cc: stable@vger.kernel.org # 3.15+
Link: https://github.com/seaweedfs/seaweedfs/issues/12116
Signed-off-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
---
Notes:

I fixed this in FUSE as ->flush() can wait for the server. In fs/locks.c
the unlock would run from the final fput() which can leave the FUSE
server waiting on itself. I use file_count() to find the last close as
fget() rechecks the descriptor.

I tested on arm64 and x86_64 with KASAN and lockdep using my own small
/dev/fuse server. It fails without the patch and passes with it. When I
used the file address as the owner a late unlock dropped the new lock in
20 of 20 tries.

 fs/fuse/file.c   | 102 ++++++++++++++++++++++++++++++++++++++++++++---
 fs/fuse/fuse_i.h |   3 ++
 2 files changed, 99 insertions(+), 6 deletions(-)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index f20982e2aa379..97c2175b31613 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -358,6 +358,63 @@ static void fuse_prepare_release(struct fuse_inode *fi, struct fuse_file *ff,
 	ra->inode = sync ? NULL : igrab(&fi->inode);
 }
 
+static u64 fuse_scramble_id(struct fuse_conn *fc, u64 v);
+
+/*
+ * Unlike the struct file address, ff->kh is never reused.  Bit 62 set with
+ * bit 63 clear keeps it apart from pointer based owners.
+ */
+static u64 fuse_ofd_owner_id(struct fuse_file *ff)
+{
+	return fuse_scramble_id(ff->fm->fc, BIT_ULL(62) | ff->kh);
+}
+
+struct fuse_unlock_args {
+	struct fuse_args args;
+	struct fuse_lk_in inarg;
+	struct fuse_file *ff;
+};
+
+static void fuse_unlock_end(struct fuse_args *args, int error)
+{
+	struct fuse_unlock_args *ua = container_of(args, typeof(*ua), args);
+
+	fuse_file_put(ua->ff, false);
+	kfree(ua);
+}
+
+/* The reference on @ff delays RELEASE until the unlock is done. */
+static int fuse_unlock_ofd(struct fuse_file *ff, bool sync)
+{
+	struct fuse_unlock_args *ua;
+	int err = 0;
+
+	ua = kzalloc_obj(*ua, GFP_KERNEL | __GFP_NOFAIL);
+	ua->ff = fuse_file_get(ff);
+	ua->inarg.fh = ff->fh;
+	ua->inarg.owner = fuse_ofd_owner_id(ff);
+	ua->inarg.lk.type = F_UNLCK;
+	ua->inarg.lk.end = OFFSET_MAX;
+	ua->args.opcode = FUSE_SETLK;
+	ua->args.nodeid = ff->nodeid;
+	ua->args.in_numargs = 1;
+	ua->args.in_args[0].size = sizeof(ua->inarg);
+	ua->args.in_args[0].value = &ua->inarg;
+	ua->args.force = true;
+	ua->args.nocreds = true;
+
+	if (sync) {
+		err = fuse_simple_request(ff->fm, &ua->args);
+		fuse_unlock_end(&ua->args, err);
+	} else {
+		ua->args.end = fuse_unlock_end;
+		if (fuse_simple_background(ff->fm, &ua->args,
+					   GFP_KERNEL | __GFP_NOFAIL))
+			fuse_unlock_end(&ua->args, -ENOTCONN);
+	}
+	return err;
+}
+
 void fuse_file_release(struct inode *inode, struct fuse_file *ff,
 		       unsigned int open_flags, fl_owner_t id, bool isdir)
 {
@@ -372,6 +429,9 @@ void fuse_file_release(struct inode *inode, struct fuse_file *ff,
 		ra->inarg.lock_owner = fuse_lock_owner_id(ff->fm->fc, id);
 	}
 
+	if (ff->ofd_lock)
+		fuse_unlock_ofd(ff, ff->fm->fc->auto_submounts);
+
 	/*
 	 * Normally this will send the RELEASE request, however if
 	 * some asynchronous READ or WRITE requests are outstanding,
@@ -432,10 +492,9 @@ EXPORT_SYMBOL_GPL(fuse_sync_release);
  * Scramble the ID space with XTEA, so that the value of the files_struct
  * pointer is not exposed to userspace.
  */
-u64 fuse_lock_owner_id(struct fuse_conn *fc, fl_owner_t id)
+static u64 fuse_scramble_id(struct fuse_conn *fc, u64 v)
 {
 	u32 *k = fc->scramble_key;
-	u64 v = (unsigned long) id;
 	u32 v0 = v;
 	u32 v1 = v >> 32;
 	u32 sum = 0;
@@ -450,6 +509,11 @@ u64 fuse_lock_owner_id(struct fuse_conn *fc, fl_owner_t id)
 	return (u64) v0 + ((u64) v1 << 32);
 }
 
+u64 fuse_lock_owner_id(struct fuse_conn *fc, fl_owner_t id)
+{
+	return fuse_scramble_id(fc, (unsigned long)id);
+}
+
 struct fuse_writepage_args {
 	struct fuse_io_args ia;
 	struct list_head queue_entry;
@@ -472,7 +536,7 @@ static void fuse_sync_writes(struct inode *inode)
 	fuse_release_nowrite(inode);
 }
 
-static int fuse_flush(struct file *file, fl_owner_t id)
+static int fuse_do_flush(struct file *file, fl_owner_t id)
 {
 	struct inode *inode = file_inode(file);
 	struct fuse_mount *fm = get_fuse_mount(inode);
@@ -525,6 +589,24 @@ static int fuse_flush(struct file *file, fl_owner_t id)
 	return err;
 }
 
+static int fuse_flush(struct file *file, fl_owner_t id)
+{
+	struct fuse_file *ff = file->private_data;
+	int err = fuse_do_flush(file, id);
+
+	/*
+	 * If this was the last descriptor then unlock before close() returns.
+	 * fuse_file_release() covers files which are dropped some other way.
+	 */
+	if (ff->ofd_lock && file_count(file) == 1) {
+		ff->ofd_lock = false;
+		/* if this fails then fuse_file_release() tries again */
+		if (fuse_unlock_ofd(ff, true))
+			ff->ofd_lock = true;
+	}
+	return err;
+}
+
 int fuse_fsync_common(struct file *file, loff_t start, loff_t end,
 		      int datasync, int opcode)
 {
@@ -2576,7 +2658,10 @@ static void fuse_lk_fill(struct fuse_args *args, struct file *file,
 
 	memset(inarg, 0, sizeof(*inarg));
 	inarg->fh = ff->fh;
-	inarg->owner = fuse_lock_owner_id(fc, fl->c.flc_owner);
+	if (fl->c.flc_flags & FL_OFDLCK)
+		inarg->owner = fuse_ofd_owner_id(ff);
+	else
+		inarg->owner = fuse_lock_owner_id(fc, fl->c.flc_owner);
 	inarg->lk.start = fl->fl_start;
 	inarg->lk.end = fl->fl_end;
 	inarg->lk.type = fl->c.flc_type;
@@ -2651,10 +2736,15 @@ static int fuse_file_lock(struct file *file, int cmd, struct file_lock *fl)
 		} else
 			err = fuse_getlk(file, fl);
 	} else {
-		if (fc->no_lock)
+		if (fc->no_lock) {
 			err = posix_lock_file(file, fl, NULL);
-		else
+		} else {
+			struct fuse_file *ff = file->private_data;
+
 			err = fuse_setlk(file, fl, 0);
+			if (!err && (fl->c.flc_flags & FL_OFDLCK))
+				ff->ofd_lock = true;
+		}
 	}
 	return err;
 }
diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
index f741c31ea56e5..1cacb6bb28d4d 100644
--- a/fs/fuse/fuse_i.h
+++ b/fs/fuse/fuse_i.h
@@ -350,6 +350,9 @@ struct fuse_file {
 
 	/** @flock: Has flock been performed on this file? */
 	bool flock:1;
+
+	/** @ofd_lock: Has an OFD lock been taken on this file? */
+	bool ofd_lock;
 };
 
 struct fuse_release_args {
-- 
2.43.0

