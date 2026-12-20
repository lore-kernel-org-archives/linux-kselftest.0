Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797801897;
	b=RQWexn/RwSidUPzOSC55bSRafamtX1ULMGkh6d1ITWj4sooZVBvbp4oT4LI3f6/++7S/
	 xMlz9uU7srk4OkTVa/acc+k05ucMvdf6fucguJqi5piYf3cnUWMjrdU4Inud8DSspilPH
	 WMXDZVXTZyH08BwGuK+WAO93X6IhvP71Td2zoV51iNvMP1lRguHQ+DKBs0WgmGenMZtXH
	 fUVPDjZ/sjSTjhrc4jFuCmjMXEHXeu9IRLSn/6B08BeddYqeY+UBFk6w/QZpl42zPnanT
	 jATnKsBAl2ndhzdCiNE3vUq7TSndttEnJ1T3uzflQ2W8MokSW2vzVBdEsmkDCyCLdPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0rUsK/xZmgqzxByM84i1W8WExg3nq7Wv1z/GEud9WPY=;
	b=dk6P645qYxlYVkenBM1MkNrJdF0Y4/Zu6RK/wzz4UrmrPJBP1uc2Ea7E1ijNmzlfGz02
	 736IumKf3GMbEcLGo/JOcmoAfmBDj5Zzsmr2nUMhUkIsXxmbCISn/xTExLCrT021wvAta
	 xykkEaUzw5HvHhd/yPCeG7N+Bva+2VSxF0HBx59jd+/HurVJC/UY/H2A340qKo5mmK7Wb
	 lyGlcf2KYqql5GjSvxAp5SgY7GLBM7Rs19QnHwPTR5O2vhGlFH39Osidv4vPHnbD9YLiO
	 2elOvP/K9rRjVAx5izwLZyNhcNfZSd7FfOKKZJWj9CMplrCZbMj8PwGb7Zj8yWJmTgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VznB335t;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89401606A338
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 21:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89401606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VznB335t
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so15887525e9.1
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 13:24:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797801896; x=1798406696; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0rUsK/xZmgqzxByM84i1W8WExg3nq7Wv1z/GEud9WPY=;
        b=VznB335tFOP7PsCVWbi0CV+Np5CyN3xQJHCjfe9sPxiZQj43wEwDM8fRkjaPpubuGq
         0LZmXX0c6Zl4VmsPkjQmHw/71DegAdUxj/165mdd9mXV8UxaETsp+Vr2cfzA0knRfmmJ
         Z/OPfbPV2bK2/VDqNnrF3nNGKVqsGVuwMJ3xO6yEzUzgC3Szp6Qs2uj0mCX86X7ADI8l
         yjzaZ/cgMbzcL3LlCkIny02Vzmc2rrbiqRF8GNXI7RiOyYfwZGXfk/DxiQ/iQQjRyZjt
         dTrlmtTlGqc2QUZTQHOr5vH+jD0+g6l/9p97oOGhhPkNPvv67yvDiyU8wrtdTptaL2gT
         BJOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801896; x=1798406696;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0rUsK/xZmgqzxByM84i1W8WExg3nq7Wv1z/GEud9WPY=;
        b=eQOMvo/QHdoxM7I4CqbAvOidmTdPAKNHlhUZejb+/f1PiFRtYIgjvvvovYO2igXNE6
         /gREVACgi1tZn1IpknlT9N4vam11aYjTHprjipTOBcI65CAVHgkYzlQ3HAdF/7MCqNEX
         vqYNUv5FbIO+obX53o5Kn3V+OgO+KrfcwRsJhRaTLI/BcjLmIcFyogkpzOkFP9p6qSI3
         WucqVZqg8LLPtgAQWx1G8TOcEG+BEahSXa11MMn7knk5+vC+u/OQIkGWY8joey9cYZKl
         IPxR3YQciOykNjQhPkl1jTb7PZ0YdBGG8pNQDMsMVNM1brWTgvwdIQRmudVmoZYtWLkw
         f1PA==
X-Forwarded-Encrypted: i=1; AL+hErGnfykLEEwdIOUJwVui3gyk7J5XG5Xu3pP/D/krd5UFdkLYHFO3FUTkpZOLrGatPaD9n1fdCbLf8nz5E0U3S2c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfZO04t3ISu2MJyjT7AKbR3NzYffwM/WdvP8V3Ge47sk1eb1X1
	y3J573dmwC5W1kP14DAw+F7x87o2bRax5ULtudF+lcB/XrF5iPxA03jXy6C5NwZ/6UV7yg==
X-Gm-Gg: AZFdTZeZA/CzSQqzU5/nn7Jv/QSu3z8pjYAxAdAiBQwXvFWMT0VfndxBqk2muUSiHLV
	CtzButmraX0Mf2pBVpGyL5rGSgfU8sfjOrriALMnG9Wv3k0uUFiXOyT4+NCXb2LEVTW5zLbGfSV
	qHy/kIefNqEekPAW/8YzAIbDBbx+j2KUx/2kbj5cZOhZbUNI1JrspNrBVv46+mvzUVkFzLNYs8H
	qdXfPLMJWvgu2ScItYDMWEAMh9Vy5PBLaqa1TVegcYDfMsaCndFHQIsz1+b9dwN4czMhndtI1hV
	xzLih9jeWWAVYm74nUB30+rPUS1aVGUsIyXBNuSVAU6OBfUESUWMNiTjSVoDOG14vDAy27QdeFs
	bkWi+N/4eJemaSVVIpORAU9ewwLFk1Xi5BgDwjMbnlPsBC71+JLtrzH1mdHfGwaQbtMUcvqoNLW
	0anM9/tfuYPcFOAnBJn7oNSkQPD8bUbxcQJyudB4BS7Jbv7BUwTv+28qDfzDs+GGREOkSXNZrEa
	UL2sGLE/LmpM7jdK1/N1MeYuD5uNYciExGmtYFfC+IKvIb6HfPZTdpgoOBymdqNTKZvl1W0ke13
	G64tF8W1ymXUorb91almTjvNvhuc6MYcI6b1zX4uddvjeDCyC2+UOILPqOioC1wZT6NNCRCPLsz
	AkgMbmwMg7Rzk+qft
X-Received: by 2002:a05:600c:aca:b0:4bc:1cc8:9500 with SMTP id 5b1f17b1804b1-4bdade6316emr87569285e9.15.1797801895792;
        Sun, 20 Dec 2026 13:24:55 -0800 (PST)
Received: from DESKTOP-OL07BOP.localdomain ([87.116.177.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm10570258f8f.5.2026.12.20.13.24.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:24:55 -0800 (PST)
From: Hristos Nenkov <nenkov2004@gmail.com>
To: miklos@szeredi.hu,
	shuah@kernel.org
Cc: fuse-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] selftests/fuse: test non-owner ACL updates with and without POSIX ACLs
Date: Sun, 20 Dec 2026 22:24:43 +0100
Message-ID: <20261220212443.367596-1-nenkov2004@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When default_permissions is off, FUSE leaves ACL permission checks
to the daemon. The existing cache tests run as the file owner, so
they cannot detect an unconditional ownership check in the kernel.

Use the acl_cache_onoff fixture with a root-owned file and an
unprivileged mount owner. Without FUSE_POSIX_ACL, require the daemon
to receive the exact ACL bytes. With FUSE_POSIX_ACL, which enables
default_permissions, expect EPERM and verify the ACL was not stored.

Skip the test for root and skip the passthrough case when the mount
does not support it.

Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
---
Test sources: linux-next next-20261218 (1c7085b7b1c1)
QEMU x86_64, 1c7085b7b1c1, uid 1000 in the guest.
non_owner_set_acl passed in both docache and nocache, no skips.
LIBFUSE 3.17.2 (temporary static library)

OpenAI Codex assisted with source review, drafting the regression
test, commit message and local validation scripts. The request was
to identify missing coverage and check for prior submissions.

diff --git a/tools/testing/selftests/filesystems/fuse/fuse_acl_cache_test.c b/tools/testing/selftests/filesystems/fuse/fuse_acl_cache_test.c
index 9c8840fe816b1213eb954b88a3a7ac38c67c65a6..d2659ba60e7dacf9b2cf5b5ee38a591df8c8475b 100644
--- a/tools/testing/selftests/filesystems/fuse/fuse_acl_cache_test.c
+++ b/tools/testing/selftests/filesystems/fuse/fuse_acl_cache_test.c
@@ -519,4 +519,48 @@ TEST_F(acl_cache_onoff, test_acl_cache_invalidation)
 	TH_LOG("Invalidation through FUSE_NOTIFY_INVAL_INODE: OK");
 }
 
+/*
+ * The mount owner is not the inode owner. A daemon handling permissions
+ * must see the ACL change. With POSIX ACLs the kernel checks ownership
+ * before forwarding it. Check both the syscall and the daemon's state.
+ */
+TEST_F(acl_cache_onoff, non_owner_set_acl)
+{
+	struct stat st;
+	size_t stored;
+	bool matches;
+	int ret, err;
+
+	if (!geteuid())
+		SKIP(return, "run as an unprivileged mount owner");
+
+	pthread_mutex_lock(&g_ds.lock);
+	g_ds.uid = 0;
+	pthread_mutex_unlock(&g_ds.lock);
+
+	ASSERT_EQ(lstat(self->pathname, &st), 0);
+	ASSERT_NE(st.st_uid, geteuid());
+
+	ret = lsetxattr(self->pathname, "system.posix_acl_access",
+			acl_a, sizeof(acl_a), 0);
+	err = errno;
+	if (ret < 0 && err == EOPNOTSUPP && !variant->cache)
+		SKIP(return, "ACL passthrough unavailable on this mount");
+
+	pthread_mutex_lock(&g_ds.lock);
+	stored = g_ds.acl_size;
+	matches = stored == sizeof(acl_a) && !memcmp(g_ds.acl, acl_a, stored);
+	pthread_mutex_unlock(&g_ds.lock);
+
+	if (variant->cache) {
+		EXPECT_EQ(ret, -1);
+		EXPECT_EQ(err, EPERM);
+		EXPECT_EQ(stored, 0);
+	} else {
+		EXPECT_EQ(ret, 0)
+			TH_LOG("lsetxattr: %s", strerror(err));
+		EXPECT_TRUE(matches);
+	}
+}
+
 TEST_HARNESS_MAIN
