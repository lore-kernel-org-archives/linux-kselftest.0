Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737376;
	b=dphDNqavbXPySlsv174Uf1zH2ffcL0TzxqTZ8CaVeckoRp2XXhtPJPkGFZ0dCRjIUpnt
	 YFoLH9iUsAtATXMpP2Ew44hdKdBig+F9UsBNHbHrMfI/n3ZmSTXwa8jReyhW2FryMdckW
	 AEqice2onjD/nbHcboRV88LnKxtrQQ0EYrOlKwD3/zP/JpkRy9IgJjxZuHHutaCCoLP0L
	 Pt80ycBmYbAf974CBi2SqKLHyv8knYLg5kTs6y1iPzQs2HCt+bCTrNeMauCRYsPXYIyg1
	 9DwdUCjF3rYLh5lDyJCHW1QTyMV+hve/6i7J/C9wn1WgsSjzdKp4Bag381AxMndvGNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6G+pO+u2U2yVUbQcNjntcrhvL0BIfEZU44rV1//kpdY=;
	b=1llWvmYSaAGn01pIozrAy38T1D0Xaew5i6fZVyxVHNCwvzRKkJU3hlw7J2+NoMN7Tu5P
	 WsGS1H6e2XSsu9uqm499nFtKlqNMYvXWs7JS485RFj0C9fgUyr/yWKQ49RfXcVq59pvxj
	 olMj+g3ctz8EhqtSNCnIcJqLIRHUsQ4U50NxkRItbJxAgSg2P943vbX6eKg9zqRhH+TxZ
	 fD82RJntMNa5uxyf7tx1/ooPAP3ge9b4dB64LY5rwIiSZL6ZM/Ku8DJNhGpHkfovTvlXU
	 YxoukG5NL6amzvQo8wiutQFjB7Jblhuicvz3xxa1bQfdyectq/dyXBbs9s8wCrARXtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mocxromD;
	arc=none smtp.remote-ip=74.125.225.73
Received: from mail-wr2-f9.google.com (mail-wr2-f9.google.com [74.125.225.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C481606A333
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 13:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C481606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mocxromD
Received: by mail-wr2-f9.google.com with SMTP id ffacd0b85a97d-4ae2ab86bd1so1042938f8f.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 05:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737374; x=1797342174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6G+pO+u2U2yVUbQcNjntcrhvL0BIfEZU44rV1//kpdY=;
        b=mocxromDSXsxbHf5DEMSw+qLTGqDQgohtSUGXmY1JlNG40zglOzVwK39WjMj/XBdtm
         briQOJnOPmN73dCNFw/32soJK1232MK2lvChOcLcH2KjWqw+C5hYx13q694ymOopsBTG
         4AIcIgLhPb+2Km4e9J9LN8eTHJ/p/nsoXYA7wKlbycZZ4quZBJQx78FabaTun8kS9F1O
         CaAPEekgwdGvjop7bAGSeyfuFEbFEyib1j7JO58r751SSPGeTtcC5lf9DQYAXrkKEYWL
         yvy+npV+N/wyjDHa4pzJEfWv9GU8Q+hR34QfXMWrXj0GUrSBDEgCIDbTPhrK0uRp7iOL
         1tlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737374; x=1797342174;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6G+pO+u2U2yVUbQcNjntcrhvL0BIfEZU44rV1//kpdY=;
        b=iPnHaXkC71sVe8xpXPVbBVSXkkkWlYOq+9dwbbsxtJEGyUNOXejxmA6EQUysfCmpDZ
         8oav7PGh2XAxMzaJWlbliZFf+hdHS5VHNyzOq9/L1pf5JH5FkHbm8lGKGOf4ESZjWx75
         l8yhFh+gFHJ0Q8wmSmfY2UOKBTiItChs675uxXy+6p2B7h4rTrAT0hJE4OOi3WxtpoFU
         Sdjr9VecahHPj0i2ZCF7H13fycRfyRneiLHGVxHYSLMjO8zkqnmoBYEjndR6tfDbU9L0
         FyFRQJGX6RVSUurm3wEip4sR0Lo4/mJ74HY8f7bDrc/6yXFIwvN84Iqx5pEfHVSufWFW
         VdNg==
X-Forwarded-Encrypted: i=1; AL+hErEs5YDm/vtk9sooYaqkIuM3D/hBFBa9Vuq5uPQ4T76gRRH+uQnXOAVFSrrIzf1lG+OynOBj2X0B3P2LacAbuNY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqtS/Q3NDvTF2As4H1E7y4sq0oWIdiZZ5CPmLES7jriPR/1U0+
	GiIjYXDekX7lUBZshv7uUA49gKFE+Yc5Lg+6LXP+5DbpkmN43soHZUpO
X-Gm-Gg: AZFdTZd7PEt5vOgik57G3+2kIKhKUIdY5qEI/wEAk3dXynG2JU2GSrxO7zXr0pMEl3x
	q4Ab9qDAQGgl3F1bQopC5fsqKV0BDe7ZjtV2NqDydVcyTpaK0uXVSV++5adKW7zoq0JwWCzWSyG
	BUTXstV5x5fmvpCvxzxtPfWaOm7etNJ798V0N47NWwC+2j3XaYGBkdtCuI9lEY5Xa5VhMv5+FIY
	7Lr+J0woRGu4tG24LXaunPLzn3lArGqiV1EiVHzhu/Spa2Ibml64LgOUTppi5PET05CYS7dfDUN
	SGmIReYqWsjnS6EHFRwgTjF1YKvp46iv+9wgf6Ef4ZtMrD39oobJ1VswHVQ8k+QYTX47w6E8YE9
	4iriqM+fJihBYT3rMZP6mBfiV8mepSuD7WyJc2IFFRzMqHcHZkQNceTH/aHBf57VToCPUjolGj8
	aIzyUhYp+oqsaWUkfdlb54BPzMTAnDE7/rs8nIq+gB0B8wv4lUeM89My37wWE6l2ZXFD72rFaM5
	HzdFFdLPwT4UNQVrsAEZr7U/pmdiih/yZ/my5WEA6HVQ8bWN7e/v9GWQ7yD2XvEfm2ZY1tESeFI
	nK1lUYPqhTG8r0GFFl/5lRn4TscvlURwPyMOzTx0AOK8CeyNxclyOnSw
X-Received: by 2002:a5d:5f8e:0:b0:4a4:14db:233b with SMTP id ffacd0b85a97d-4d1e7b83b1cmr29110311f8f.12.1796737373844;
        Tue, 08 Dec 2026 05:42:53 -0800 (PST)
Received: from barros-lenovo-ideapadloq ([2001:818:ea89:7900:b672:72b5:959d:7309])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm32133011f8f.35.2026.12.08.05.42.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:42:53 -0800 (PST)
From: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Giuseppe Scrivano <giuseppe@scrivano.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Shuah Khan <shuah@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	linux-unionfs@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Subject: [PATCH] selftests/filesystems: expect EIO for missing overlayfs lowerdata
Date: Tue,  8 Dec 2026 13:41:31 +0000
Message-ID: <20261208134131.381639-1-bxrrosbusiness@gmail.com>
X-Mailer: git-send-email 2.56.1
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

fuse_passthrough_overlayfs_metacopy_file sets up an overlayfs metacopy
file whose data in the data-only layer is missing, and expects the
lookup of the data to fail with ENOENT.

Since commit 0d5e729c515f ("ovl: return EIO if the lowerdata is
missing"), overlayfs returns EIO in this case, so that the file does
not look like it does not exist. Both fuse_backing_path() and open()
now fail with EIO, and the test fails on next-20261207:

  pseudo_backing_test.c:714:...:Expected fuse_backing_path(fuse_fd, "/tmp/merged/file", O_PATH) (-5) == -ENOENT (-2)
  pseudo_backing_test.c:717:...:Expected errno (5) == ENOENT (2)

Expect EIO instead.

Fixes: 8fe55494e59a ("selftests/filesystems: add backing file tests for pseudo files")
Signed-off-by: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
---
The two commits come from different trees (0d5e729c515f via overlayfs,
8fe55494e59a via vfs), so the test only fails where both are merged,
as in linux-next. I'm not sure which tree should take this.

Tested with virtme-ng on next-20261207: pseudo_backing_test passes
17/17 (6 skipped).

 tools/testing/selftests/filesystems/pseudo_backing_test.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/filesystems/pseudo_backing_test.c b/tools/testing/selftests/filesystems/pseudo_backing_test.c
index f45bb014a374..5e1ee773e5f5 100644
--- a/tools/testing/selftests/filesystems/pseudo_backing_test.c
+++ b/tools/testing/selftests/filesystems/pseudo_backing_test.c
@@ -712,9 +712,9 @@ TEST(fuse_passthrough_overlayfs_metacopy_file)
 
 	/* Nothing opened the O_PATH file so the data is looked up now. */
 	EXPECT_EQ(fuse_backing_path(fuse_fd, "/tmp/merged/file", O_PATH),
-		  -ENOENT);
+		  -EIO);
 	EXPECT_EQ(open("/tmp/merged/file", O_RDONLY | O_CLOEXEC), -1);
-	EXPECT_EQ(errno, ENOENT);
+	EXPECT_EQ(errno, EIO);
 	EXPECT_EQ(close(fuse_fd), 0);
 }
 
-- 
2.56.1

