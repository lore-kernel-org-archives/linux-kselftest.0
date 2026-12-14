Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217498;
	b=HSYGgPtbooPUcxX0g40abd0Bl3aRz9tBIWb4l/O0WI70j5PiOVGdlrlnDVeF50TDg5gz
	 KMPHskzo/rmFpyN9Civbh5DU3f9x7xMvud/nq43AIE5loq897t+OXpDfXDcsbzya3vJFs
	 H+aPokxkc+WKAlY4hPvlhAPmLOCpqLEkX8L+J3AXUZ1oSSiXZiGjxOSrId1Dg0q0ZVzvZ
	 IT1ddSpf4kfzonk3hDfjw+v1gyByZUDj2P8oAC7NzPNJ68wJQXnVfgLaDPCjGGzSNgont
	 82kfcKihYOw27wFGSNmMQPFLkUZ+zxpDAGuDNQ1Eps56BHqICguapzqkWocNwfkb2kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1AnTCqwO30GlIxH6rfEXdrKiYZGnipkx64h7GBapVuc=;
	b=LH/vjWrSk3fKMlThyyXcN2mNZ0H7S4mGTvGnWNn4YB1HM6m/w/74Gcf83Bz85GvasqzM
	 oOEK2fOzag5ZQ9tF3YIdd470CUTM4I4ldATW4yqRflGhFFKZWKfc4uYB7NuWVJ+CgYmPf
	 A6G2Ws+w7OhyrmFZH/qBp+1wFowIfowxvfwtdhS9FNR+F1buqSLw703TWugk3c2DCyBcl
	 5jVMf7lCc+zKsOq1sIqpnz158ML3S13t6hm9ymHPbRoRAinBcDuwDdFtwEkQsiibvNrvD
	 Ep3M9OwCTbwAQQEwR+iPbEec8CvR/FMS1pOHhtHrSHAfFRr5Eua189mWSowoNH0m6Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KaCxAqBY;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF68E60A262F
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 03:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF68E60A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KaCxAqBY
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57f0cbbac11so3031340b6e.0
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 19:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217497; x=1797822297; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1AnTCqwO30GlIxH6rfEXdrKiYZGnipkx64h7GBapVuc=;
        b=KaCxAqBYw/bt5Hq3DahFWOknHuHU3ZkobSDJ2FNy951ASBIclqqDjD4FkfrLpvxOBA
         VaEBgXxyDXB8HI8I3UnmW6DEXrzeH0k5J2dtp43tB9+bWiZv4ng0XKW8VdnKsduHDQcM
         Yij2fdQPKj8YXpyXZ7RFjyREnr4kf+qdOMtHsillZ9T8vhBGIrYFEeX1idzMptJCtqO+
         NXXQzJdc2Esgv89Mku5cpo6F8nZfMj9hZc7QBz1wtibB+0yjMHkOb3KspaVu49buWN/e
         l+mXu9UAnUg67HEe5E6+FsW0fJgf5/Zxh0Usg4oe516JJ0s3F4ZtvIkCz4zV8H6wACNe
         SZNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217497; x=1797822297;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AnTCqwO30GlIxH6rfEXdrKiYZGnipkx64h7GBapVuc=;
        b=paY/gpZof7X+iMeXfuVoEGjlR3DERNcqx3jJtVlcZGmJO7GeqDY853hZg+cNVgjDK1
         BTx8t9b+q61xzHBbFdsCr2JKWzEIrDtopmpd32i1YqqLMVvKtjvJpMd1vRY5wMk7cMrQ
         74U1q3fsAfB6U8n910e74kHFRU4+TU3CFInHJIDGki5bwceQ23VhRlzaTclgK6OHCI02
         D9v5G9Lay4qEdobiNDz99ITaATq2/yoyS5YxizH7UloL+dGIyPWEz3pZZhtsVo3dEBdW
         u0mC9UoR8qtL7I0kvQ19OrzH05/81JvL1oiQ4VgqWY5byVjZgknYag7IPE2F3lF5fvTU
         ySzA==
X-Forwarded-Encrypted: i=1; AL+hErFQ9StnJzBAY3FrZgNdqalt5luPU1X3Int1VfBVfFdOoCPOITmYAP9EfvhI70yhuXkuvJJ+MOPMm15JgF097DE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+REtIDmkxG14MbVulRqa4mgSnnaDKNWw2UDDze2inji8PaKMJL
	+UUgg7NuRaWRUEhZRGSfdsgv5rrI+oxoSMint6J8a75Y5cqHdvyuUT3gjq0NM41KU9UhIvYbu3u
	wKh6x/mKW3PtqmiFA3gIP0krBuA==
X-Received: from iohf2-n1.prod.google.com ([2002:a05:6602:a5c2:10b0:9ea:d3e5:958d])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4dcd:b0:71a:eb80:7546 with SMTP id 006d021491bc7-71c5b4a38c7mr5284173eaf.35.1797217496566;
 Sun, 13 Dec 2026 19:04:56 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:46 +0000
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-6-souravpanda@google.com>
Subject: [PATCH 5/7] vfs: allow fallocate() on character devices
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

vfs_fallocate() returns -ENODEV for anything that is not a regular file
or a block device, before it looks at f_op->fallocate.  Let character
devices through as well, so that a driver can implement ->fallocate().

No character device in the tree implements ->fallocate() today.  For
those the only change is the error.  Instead of -ENODEV they now get
what the checks further down return, which for an otherwise valid
request is -EOPNOTSUPP from the f_op->fallocate test, as for a regular
file on a filesystem without ->fallocate().

The first user is device-dax, in a later patch, where punching a hole
releases device memory.  An ioctl could do that too, but
madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
through ->fallocate() lets an allocator release part of a device-dax
mapping with the madvise() call it already uses for shmem.

The permission and sanity checks in vfs_fallocate() are unchanged and
still run before the driver is called.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 fs/open.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/open.c b/fs/open.c
index bb484b07390ac..95ae2d2c1f075 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	if (S_ISDIR(inode->i_mode))
 		return -EISDIR;
 
-	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
+	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
+	    !S_ISCHR(inode->i_mode))
 		return -ENODEV;
 
 	/* Check for wraparound */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

