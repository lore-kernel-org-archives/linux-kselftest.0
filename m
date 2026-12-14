Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250540;
	b=RtBHwV2McnMNijCAcENYFuZdAR8sUfJq7cMkl6FbRONc/rQsZwAaA+v54284hCKBfShc
	 QZ6SZ03qVGIJZuQnSBMNkpuIHdB5tvrePVDj1Ij+TRUFuuA4PMTzGLanZl8CIzeTjAlhC
	 bR3E5KNhJdS7+5ohH4aXFn9cgJfhG9PgShwx5rJi1w3yUP4k+8rCQ7bVms0ybxhl2HrWS
	 +zbl+8skvXvlvRvOe7tVO8HCiLBA5xRduZd7m8+WkdEm9z6kpLtAyA+sGJPMLx/wDboSU
	 fwtGp1K/II6jDr/rVhpoBTrrS+NaMQr5bxGREcpnUlLOpp3UoExabsfjIxVCFmavuig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RJVJAkw91hZxL004nM2a+sjr+R+ggqpNZXTzqu679vQ=;
	b=MCvXM1zLMZhl3VcCr2Qws8hWTN4kq9EZZsrJj9v4l0upQOkK0hlyAodJ0PSdwpq+N5cB
	 A2EJTF7jkAc75kaoBbgEn/1LlCvhQHQ6mcaJekfdWc40siExs22ZPbg2aCTuLWA/E5fbD
	 RT+hgz5a0yWMapew2jYtfv4GfiWajZujfupDixblsw9kJi9OGDaRtbRZ4IHserqSgQe+h
	 1KqUy5hem/JfBriDMYYOKda6YOOT47UNN4If6+iU/mVQ9ywdHNQupLcF9B+kcvgyz3AW9
	 hPYpolgUjB2dVJ0qwxFyxgAVB0r2ukANnjEIgRpXheXPZEzA1dMUSp8BdS26C42Xfng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XcpJtHu+;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDC6606A31D
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 12:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDDC6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XcpJtHu+
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so4683960eec.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 04:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797250539; x=1797855339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJVJAkw91hZxL004nM2a+sjr+R+ggqpNZXTzqu679vQ=;
        b=XcpJtHu+HkZ3PCCk2IE3F5TMEmgndCO88r3w+i6SKK8Tzk3bvLRyg9GhIDHW6Ha9iC
         cYydCazTXsaFVLdZNiQWMw3JG5yxzVgLmMLWD+PuPzuk4187MDglv6jft7IlWoH2b5uv
         pttPwQAPSAi1xdTSC+YhmrVxH8D/qtAtFbiXNjRlmHCNalR95LddDmbM6vTj6bSXSrk9
         id2uAO4S4SrGz73blDr5MUyIYTBBBEzVzDGWoR1s/a69XxZEQv6y41z7uAjCes2cbIfb
         gR5Kw7FhsB/CclN3gOI2v9IsyosGUEW0F3CeNPrBb43smkj4H/eL69/8qKWjosLnlO3I
         WCzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250539; x=1797855339;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJVJAkw91hZxL004nM2a+sjr+R+ggqpNZXTzqu679vQ=;
        b=PnDo9s3t0G9JV6jHwpu4jjCzTuTNwALXYrpXAxu04DmXcID+ARGPHmgrea4aJ9LYmB
         Q59u8IKUYoEaopBvmVpSJyPCcVjAy/Cnm9IXmzpjveqbTNluAJ289gj6iYf4cZxkl0WH
         keoYAjEz3WUhURuVqlm3ynhEUFld739giJVKmFeclXXkbopo4ZxgqD/l3GBY6hIfDbpp
         6PUV9w0p+GZNsb9ACTyojOTk6TtXCCm1DA3/9+nBbyRdjzHxiCMHz2tA8m/dyyPq9Pd3
         aYdWo57n1vQR5HcyrrcOZBvOVCOQk8TJ40oDBzmePqVb4xx/+4i7gGByUbHsNO+Bvbct
         pXdA==
X-Forwarded-Encrypted: i=1; AL+hErGWA1uejZMPhchQeKsq8HmawgXv1p5nthQROsBqlMS0UeDa3xbgqI4F8tqI7JiWuaTWK/SENsQs3gSf6fnhKnA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUPFu8158Fz8qC/DrZIXplOKPFfLjViWgLiTWZKilKhRphKLwo
	DfeqbxO0I3ofECC7h67TwWoEwnt3+x40AX+Bb6BJpL4QaSZzlR+sPA5k
X-Gm-Gg: AZFdTZc30t/hyDG+fBLz6rRbO44AyqRfiN65EIM05UG028dTnLSla0v7q2qICFh6hP8
	LG3ZQoDo7Z7RWhtjAkXcn5I9TUuR/BL1VF98Y4d2hZN4szWksVw43kjP+iTIzX5QMBhX0hQ0aXh
	D+MVsFc9IV9IibaN9bw8Mk2Sz8t2IfXo49XmUezGBVc45Do6gJiS90Iqc4tjBc7oIZ732+793uV
	3grKS4LsGeLqjeD6Zu8hGdANVRxqafogi8bYTR1gY3dapRSo1Q9j14dOw1znx0WAGK60ecOQgwl
	8fCcWByEzPbE5zMmX4vP2CkLC6fu0ASPRAIvoeRQFuazVB9lJlYX1tHFo3+xRscmjuNuATy1+ze
	kJ9eESQWoyPdYsPuilaYg3Cjp7rO/58gAx/QYdBLBhmtcNmHkCGeV4/FuUKcMpGfF8ikaE6VYoc
	D3OL//RJqgJgncC+NuvZBRrsCndPL5Rcq1iKoxzv8h2t6ipxzfCUPnNn85URJfHfmvAPgoSWL2K
	wfMMD+u7p+e5P9UEMqZXaEczbCprUR5RGph4/CYDpjVMuJhwWtwn90yKKfz+Jl6dvL4cy1GLhIz
	HzKGz/bH18H15ghzoGdjEqX9F5cNB8a+9wc3r3XDK2NExzh5PnrKto/B9i6ArsTiyETfbz1ogrZ
	NtBJCJ+1Rsg+rWQNvVAO9oft/uvuMcKre
X-Received: by 2002:a05:7300:b505:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-389f63c86d1mr8332481eec.17.1797250538885;
        Mon, 14 Dec 2026 04:15:38 -0800 (PST)
Received: from LAPTOP-NTHRMJ1N (p13602176-ipxg46401marunouchi.tokyo.ocn.ne.jp. [153.189.178.176])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ab3f0sm24734570eec.11.2026.12.14.04.15.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:15:38 -0800 (PST)
From: JUCK-Kurohasu <rinkairinne2.28@gmail.com>
To: linux-unionfs@vger.kernel.org
Cc: miklos@szeredi.hu,
	amir73il@gmail.com,
	shuah@kernel.org,
	vgoyal@redhat.com,
	linux-kselftest@vger.kernel.org,
	"JUCK (Kohei Shimo)" <rinkairinne2.28@gmail.com>
Subject: [PATCH v3 0/3] ovl: keep one overlay inode per upper inode after copy up
Date: Mon, 14 Dec 2026 21:15:26 +0900
Message-ID: <20261214121529.1640-1-rinkairinne2.28@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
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

Hi,

After copy up, overlayfs can end up with two overlay inodes for one upper
inode, when a lookup of the upper cannot decode the origin of the copy
up: in a mount made from a user namespace, with a lower fs without export
operations, or with a lower fs with a null or duplicate uuid.  The names
then differ in st_ino and do not share flock() locks, POSIX locks,
inotify watches or the ETXTBSY check.

Patch 1 rehashes the overlay inode on copy up when the key that a lookup
would use changes.  Patch 2 does the same when the data of a metacopy
file is copied up.  Patch 3 adds a selftest.

v3:
- Factor the uuid check of ovl_check_origin_fh() out into
  ovl_layer_bad_uuid() and use it in ovl_copy_up_lookup_lower() too
  (Amir).  ovl_copy_up_lookup_lower() now takes a has_origin_fh
  argument, so that patch 2 can use it as well.
- Comment why the window between remove_inode_hash() and
  __insert_inode_hash() is harmless on copy up (Amir).
- New patch 2 for the metacopy data copy up case, with its own Fixes
  (Amir).
- New patch 3 with a selftest (Amir).

v2: https://lore.kernel.org/r/20261209140952.883-1-rinkairinne2.28@gmail.com
Report: https://lore.kernel.org/r/CALKwNC8aXi+piJnC_FKdUcF+j_N24Ujq5V=JnsOGmxYFUjtEYA@mail.gmail.com

Question on patch 2: if a metacopy file has a hardlink on the overlay,
and the dentry of the other name is not cached, a lookup of that name
that runs between the removal of the metacopy xattr and the rehash can
still create a second inode.  That lookup no longer follows the redirect
to the lower, and the inode is not yet hashed by its upper inode.
Rehashing before the xattr is removed only moves the window the other
way.  Patch 2 reads the origin xattr before the data copy up, so the
window is only the few instructions between the removal and the rehash.
This comes from reading the code; I could not trigger it.  Is that
acceptable, or would you prefer another approach?

Testing: v7.4-rc6 under QEMU (x86_64), with lockdep, KASAN, DEBUG_LIST
and DEBUG_OBJECTS enabled; no kernel warnings.  As root, the new
selftest fails 5 of 7 tests without the series, only the metacopy data
copy up test with patch 1 applied, and none with the whole series.  As
an unprivileged user, its two user namespace tests run and the others
are skipped.  The tests from v2 (index=on, a lower with a null uuid, a
userxattr mount made by root, and the reproducer run as uid 1000) still
pass, and a metacopy file with a hardlink on the overlay keeps one inode
after its data is copied up.  The reproducer in patch 2 gives
"test -ef rc=1" without patch 2 and "test -ef rc=0" with it.

Tool use: the code changes, the commit messages, this cover letter and
the selftest were written with an AI coding assistant (Claude), based on
Amir's reviews.  The test results above come from runs that the
assistant made in its own sandbox, not on my machine.

JUCK (Kohei Shimo) (3):
  ovl: rehash inode on copy up when its lookup key changes
  ovl: rehash inode on metacopy data copy up
  selftests: add overlayfs copy up inode identity test

 fs/overlayfs/copy_up.c                             |  37 +-
 fs/overlayfs/inode.c                               |  23 +-
 fs/overlayfs/namei.c                               |   7 +-
 fs/overlayfs/overlayfs.h                           |   7 +-
 fs/overlayfs/ovl_entry.h                           |   9 +
 fs/overlayfs/util.c                                |  46 ++-
 .../selftests/filesystems/overlayfs/.gitignore     |   1 +
 .../selftests/filesystems/overlayfs/Makefile       |   1 +
 .../filesystems/overlayfs/copy_up_inode.c          | 387 +++++++++++++++++++++
 9 files changed, 498 insertions(+), 20 deletions(-)

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
