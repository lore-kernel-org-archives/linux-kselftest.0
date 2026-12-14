Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250548;
	b=K2nK92nBvOGnqOa8mZ5MvGfzHULfrHSWqrR1Cjkngegwgj42kKntyQE2y5dJqJI+03kD
	 mvncES88wgjAdlaiRUoIZoPnXC5QZMVyDp6QnKQz5aOWKD/jO90+NjeNAUDfLeq4gaAet
	 ZYh1zySvOU94me2sncYUA4eJnWxNGzOeoYsxuOE/dbnnzp2PW61xwaKb0uquzUf2yH09Y
	 E2lZHPfPowwK9d+so2OUnBfxGMiHuJCWpr1xo6XO7o1AQHUEQVNdTTi2uSgImaGzgfhU3
	 DBxC8zT77ZoNcR9AXf3llvp4CLTxHyoaPQHq5Ml+51Y4fuv+tPpt3VCjRhcwKnkGWwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c0QlbPdQygpccXaT2+Tqm8nqB5a3MIM9uhKoMl2h8Sg=;
	b=GYQwwj0WiZAh7qvimstgRJZ4EJqfX2ZxZsGO6am9/M+gvBp45D0oY9XXmuRT6Tj8MbLr
	 zMUd2m8VmUbAbcAoYQlHwudL3fIpljcXRyGCRHL6XT10xzWNf+V5Me8Qz4Lrb8OoiU2/c
	 qnYpHpMu0Ab8ib/nNfyPLbmLZUldtluoTfChWyRcnTl9Z8shVHqgu5ZLggBev5eqPUalz
	 TDOyGOGqjoOnIVKz1c65KgxUgkeerCWxYEDJghQChtjgU0xlBBWt4VxN9t2vt/hmSxbI7
	 wOOLhir3j/Lrl62782BDxOl9NaQn8TgLKVekoSswfY1ZUkx/92JnfJ55Q7dMhjSf+Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=svPeuzyC;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A9FD606A31D
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 12:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A9FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=svPeuzyC
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8513907eec.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 04:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797250547; x=1797855347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c0QlbPdQygpccXaT2+Tqm8nqB5a3MIM9uhKoMl2h8Sg=;
        b=svPeuzyCsU4v1O6SJvv7WAw/k06qiwEniSI3hONmCEJWKu46/3Zn/NXWPt3dWa1QHZ
         9L/iWtZ6p2XtNyhg/2TyQz0e+wH8ZEos6wrHb+osywbzcNwJVV9OB9KkQBqF7wrddygC
         VRr2zUYrLtfjvRwXT8FrlMtghj+ol+ikqjTZ+9bM6bRRuqYJE+6/rpvv+CZ755yBbYuj
         C79fLZjrTC47MqynSsUvRjbJ2k9mKOExW5e3ph6Zby0KLvJl5ve7qpjw3qiG+wrhhMSo
         EJHxt2cYT6OS4rktbEg6QbA5k9mFotozBEXe3Qmf581Rs1nV/trp+27zeFj9IEHjAhCu
         pApw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250547; x=1797855347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c0QlbPdQygpccXaT2+Tqm8nqB5a3MIM9uhKoMl2h8Sg=;
        b=qmuiSKF8gXdpi6x8d9Qjaxj0bkXLFkTydqm2YtoVATb6YgeE/N24RVEX2A6awdjPSz
         7sX//efwJhTu68Y5CCA4ua+0WhZR1i/jTi+VWpoLdQ0UYZB31ocuOf4g1eyNgj20N98Q
         vgd44vxOuTDpaD4zNhztVfyYeWDYfICmYE9lxvbLtw7CU2+35PuavZ658I0ahI/RZn6e
         2Q4jZaY7Q+kIsHJHE7KolhqFHWjmKXpwQbL3bL6G6VxVJkm975piRMtziT47+8MpH/bE
         hA85W6iUSuAle2aKZ4DXVuERsOfnl4HORmZ2a3f1Csxeh5My6DB94XWYYEQGoTJNAnJb
         vQJw==
X-Forwarded-Encrypted: i=1; AL+hErF6eCBya7O7jAHLJn/R3YYI3N00JdFoprNb/BOCnds/W5QeZcGgeO+Zkc87/TcTz2itDO0Ws963gWHRJBfcnTM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGP83C21ehglUIkcouyG3AASVLXSyEYcKykB439UiQ/PwrZqSed
	YkbfxN2a87S8hbyn98kqvloR9zdy8DEObIjgjX5U8uiDVk4byabfXMQKQbN66Z2pgVg=
X-Gm-Gg: AZFdTZf+22RyrdQ2CZo1zCFTu3QH3H9Odl/7f8rnvW2xbv1d1ZBmqRKeVJMeaSYBUM5
	ldTf4AH0lL+DoPm4AvlKz+Idbquaa2cS0LaCdbgJfYk0GnOMBXkIJwH5GzcSURjLmVxAOxap/kd
	8x4aazohkuG5+t76eyj/JlareUdzzCIe+HdhTVdGlGETJRcTbYweXiNtabBT0ySFo8B1FydQ5ec
	iLtjyLW66kSCSfjSWs4NsEy4AgaORQ4YbvPSqlo9esmpSvENcTDX4yxSLZYRS2BCkJT/yoQkiBa
	amWUIzD+tou8U4rpORGmwMFAWKEfr2WoibATd7hXNKW65fSKpUobbl3UDRzDKZDZ21sCpZ/E2xf
	45T4a8spcAgUnfW2vi+pq66TJQtt+WGTH0le2CSeZEq6DX1WHbluyFRR0NTltFz9DC/LCt2C24y
	WB4HBMbNR4vRfacehrXome3+0BQB9z2ITNFQIZU7A+ki0z5nupaLhrSjFOug8RTcseD2PH6ecbN
	QP0qAT1pAgdtifChckLolMZoFsMRAT6oKSsVnm5y7HMJE30f6tUjqj5XUaYpjyqle9SxiWSEJ4d
	R5t7Z2ivAwaajC0qVmFa15dZDqZ3vGcsBzd0Re8t/KFfMMLRApw2z8NdE2fiYqacD+RFjHd6gLO
	lMn2dl+l+tqKREH/2ad0xe0r8SbGSxnyByw==
X-Received: by 2002:a05:7300:30cb:b0:386:da66:671f with SMTP id 5a478bee46e88-389fc953575mr8351863eec.28.1797250547107;
        Mon, 14 Dec 2026 04:15:47 -0800 (PST)
Received: from LAPTOP-NTHRMJ1N (p13602176-ipxg46401marunouchi.tokyo.ocn.ne.jp. [153.189.178.176])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ab3f0sm24734570eec.11.2026.12.14.04.15.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:15:46 -0800 (PST)
From: JUCK-Kurohasu <rinkairinne2.28@gmail.com>
To: linux-unionfs@vger.kernel.org
Cc: miklos@szeredi.hu,
	amir73il@gmail.com,
	shuah@kernel.org,
	vgoyal@redhat.com,
	linux-kselftest@vger.kernel.org,
	"JUCK (Kohei Shimo)" <rinkairinne2.28@gmail.com>
Subject: [PATCH v3 2/3] ovl: rehash inode on metacopy data copy up
Date: Mon, 14 Dec 2026 21:15:28 +0900
Message-ID: <20261214121529.1640-3-rinkairinne2.28@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261214121529.1640-1-rinkairinne2.28@gmail.com>
References: <20261214121529.1640-1-rinkairinne2.28@gmail.com>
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

A metacopy file is hashed by its lower inode, because a lookup of its
upper finds the lower by name or by redirect.  When its data is copied
up, ovl_copy_up_meta_inode_data() removes the metacopy xattr, and from
then on a lookup of the upper finds the lower only by decoding the
origin file handle.  When the origin cannot be decoded, the lookup has
only the upper inode as the key, does not find the cached overlay inode
and creates a second one for the same upper inode, as on copy up of a
non-dir with a null origin.  This happens on a new hardlink and on the
same name after its dentry is evicted while the inode is pinned.

Factor the rehash out of ovl_inode_update() into ovl_inode_rehash() and
call it after the data copy up, with the lower that a lookup of the
upper finds from now on.  The origin xattr is read before the metacopy
xattr is removed.

Reproducer, as root:

  d=$(mktemp -d)
  mount -t tmpfs none "$d"
  mkdir "$d"/l "$d"/u "$d"/w "$d"/m
  mount -t ramfs none "$d"/l
  echo AAAA > "$d"/l/f
  mount -t overlay overlay -o lowerdir="$d"/l,upperdir="$d"/u \
        -o workdir="$d"/w,metacopy=on,redirect_dir=on "$d"/m
  chmod 600 "$d"/m/f
  echo BBBB >> "$d"/m/f
  ln "$d"/m/f "$d"/m/h
  test "$d"/m/f -ef "$d"/m/h; echo "test -ef rc=$?"

Before, test -ef returns 1.  After, it returns 0.

Fixes: 0c2888749363 ("ovl: A new xattr OVL_XATTR_METACOPY for file on upper")
Signed-off-by: JUCK (Kohei Shimo) <rinkairinne2.28@gmail.com>
---
 fs/overlayfs/copy_up.c   | 12 ++++++++++++
 fs/overlayfs/overlayfs.h |  2 ++
 fs/overlayfs/util.c      | 39 ++++++++++++++++++++++++---------------
 3 files changed, 38 insertions(+), 15 deletions(-)

diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
index 195015a..4ac9a2c 100644
--- a/fs/overlayfs/copy_up.c
+++ b/fs/overlayfs/copy_up.c
@@ -1126,6 +1126,7 @@ static int ovl_copy_up_meta_inode_data(struct ovl_copy_up_ctx *c)
 {
 	struct ovl_fs *ofs = OVL_FS(c->dentry->d_sb);
 	struct path upperpath;
+	bool has_origin_fh;
 	int err;
 	char *capability = NULL;
 	ssize_t cap_size = 0;
@@ -1134,6 +1135,14 @@ static int ovl_copy_up_meta_inode_data(struct ovl_copy_up_ctx *c)
 	if (WARN_ON(upperpath.dentry == NULL))
 		return -EIO;
 
+	/*
+	 * Without the metacopy xattr, a lookup of the upper finds the lower
+	 * only by decoding the origin file handle, so the inode may need to
+	 * be rehashed by its upper inode below.
+	 */
+	has_origin_fh = ovl_path_getxattr(ofs, &upperpath, OVL_XATTR_ORIGIN,
+					  NULL, 0) > 0;
+
 	if (c->stat.size) {
 		err = cap_size = ovl_getxattr_value(&upperpath, XATTR_NAME_CAPS,
 						    &capability, &cap_size);
@@ -1167,6 +1176,9 @@ static int ovl_copy_up_meta_inode_data(struct ovl_copy_up_ctx *c)
 	ovl_clear_flag(OVL_HAS_DIGEST, d_inode(c->dentry));
 	ovl_clear_flag(OVL_VERIFIED_DIGEST, d_inode(c->dentry));
 	ovl_set_upperdata(d_inode(c->dentry));
+	ovl_inode_rehash(d_inode(c->dentry), upperpath.dentry,
+			 ovl_copy_up_lookup_lower(c, has_origin_fh),
+			 ovl_test_flag(OVL_INDEX, d_inode(c->dentry)));
 out_free:
 	kvfree(capability);
 out:
diff --git a/fs/overlayfs/overlayfs.h b/fs/overlayfs/overlayfs.h
index ddddc84..131ae63 100644
--- a/fs/overlayfs/overlayfs.h
+++ b/fs/overlayfs/overlayfs.h
@@ -532,6 +532,8 @@ bool ovl_has_upperdata(struct inode *inode);
 void ovl_set_upperdata(struct inode *inode);
 const char *ovl_dentry_get_redirect(struct dentry *dentry);
 void ovl_dentry_set_redirect(struct dentry *dentry, const char *redirect);
+void ovl_inode_rehash(struct inode *inode, struct dentry *upperdentry,
+		      struct dentry *lowerdentry, bool index);
 void ovl_inode_update(struct inode *inode, struct dentry *upperdentry,
 		      struct dentry *lowerdentry, bool index);
 void ovl_dir_modified(struct dentry *dentry, bool impurity);
diff --git a/fs/overlayfs/util.c b/fs/overlayfs/util.c
index 8c76518..55b8ae5 100644
--- a/fs/overlayfs/util.c
+++ b/fs/overlayfs/util.c
@@ -589,6 +589,23 @@ void ovl_dentry_set_redirect(struct dentry *dentry, const char *redirect)
 	oi->redirect = redirect;
 }
 
+/*
+ * Hash @inode by the key that a lookup of @upperdentry would use.
+ * @lowerdentry is the lower dentry that such a lookup would find, if any.
+ */
+void ovl_inode_rehash(struct inode *inode, struct dentry *upperdentry,
+		      struct dentry *lowerdentry, bool index)
+{
+	struct inode *key;
+
+	key = ovl_hash_key(inode->i_sb, upperdentry, lowerdentry, index);
+	if (inode->i_private != key) {
+		remove_inode_hash(inode);
+		inode->i_private = key;
+		__insert_inode_hash(inode, (unsigned long) key);
+	}
+}
+
 /*
  * @lowerdentry is the lower dentry that a lookup of @upperdentry would find,
  * if any.
@@ -596,8 +613,6 @@ void ovl_dentry_set_redirect(struct dentry *dentry, const char *redirect)
 void ovl_inode_update(struct inode *inode, struct dentry *upperdentry,
 		      struct dentry *lowerdentry, bool index)
 {
-	struct inode *key;
-
 	WARN_ON(OVL_I(inode)->__upperdentry);
 
 	/*
@@ -615,20 +630,14 @@ void ovl_inode_update(struct inode *inode, struct dentry *upperdentry,
 	 * origin file handle cannot be decoded, which a lookup finds only by
 	 * its upper inode.
 	 *
-	 * The inode is not hashed between remove_inode_hash() and
-	 * __insert_inode_hash(), but no lookup looks for it in between.  The
-	 * key only changes for a non-dir whose lower is not a hardlink and is
-	 * not found by redirect, so only the dentry that is being copied up
-	 * leads to it, and that dentry is in use.  The upper inode can get
-	 * another name only by ovl_link(), which copies up first and so waits
-	 * for this copy up to finish.
+	 * The inode is not hashed for a moment while it is rehashed, but no
+	 * lookup looks for it in between.  The key only changes for a non-dir
+	 * whose lower is not a hardlink and is not found by redirect, so only
+	 * the dentry that is being copied up leads to it, and that dentry is
+	 * in use.  The upper inode can get another name only by ovl_link(),
+	 * which copies up first and so waits for this copy up to finish.
 	 */
-	key = ovl_hash_key(inode->i_sb, upperdentry, lowerdentry, index);
-	if (inode->i_private != key) {
-		remove_inode_hash(inode);
-		inode->i_private = key;
-		__insert_inode_hash(inode, (unsigned long) key);
-	}
+	ovl_inode_rehash(inode, upperdentry, lowerdentry, index);
 }
 
 static void ovl_dir_version_inc(struct dentry *dentry, bool impurity)
