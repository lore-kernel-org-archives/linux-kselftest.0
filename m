Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798181928;
	b=E1bgq5lLJOf29Ctuq5QsoA9krybzsLV/W6HYGAthaTvDV1qhngrdES804MU2po8iboEN
	 pz8lrOVoxhWSet+C77li388o79Rf/Crh4o59ylLxiEyY2lBpzMxWjf/5qBOh0Sr7kiwdb
	 ++ssP95DLP8VzTNit0S70HGFAUdc7EEtuyi5rznS7s2TYOYt1Zdzxc8GmGolj3uWlDP60
	 hUH5zghZUtzUUjPiQEpKQ7yx53Ls4COzFW3IBCTsvvlYZzP87jteCwO0l4Vq2plCIXOBp
	 66FruJoG2zr2KwAzk+l/0d3R0oDAfcpIo2Oh894rfjQG0Ye4W5QHzTT2SEloMw8zPCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=26j886R82dgM/eS25D17pNZ1Stjcl8pU9K9wVpRojv0=;
	b=gIs03QuRXl3Tl/4IrolQEEmI1vxEG2hLn/16W5OQu6FbHv3zCUR6R8uEro/nFs+xuHa1
	 ejcTT+p+EJX5v06TaDQTLDlPfEodmDsv69xgn344eAbNu/2KwgKsO/j0ROdlppJfDTSl9
	 p26R/TU5k9KaKovv7qXwIBsJ6w27HFzPpJbJcYhPM1Q6YZ/1kSJwrt5WVReEvSenyzOKp
	 zxsPssMaliCBE7anUZVpj3v3NW72f5JvvXYrRb+CXedaIQdJSGAOD3LxCow9OJYXUzbX7
	 vafdBZamFQWvDUQ3JW46iVkGkU+QDGliF9JcWwBqi9cu69vTj0GbqMuonK0GBoVV0lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZHPE1DE;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFB8606A31F
	for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 06:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFB8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZHPE1DE
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38aa42d64daso5511887eec.0
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 22:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798181927; x=1798786727; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=26j886R82dgM/eS25D17pNZ1Stjcl8pU9K9wVpRojv0=;
        b=hZHPE1DE9M9f6miQiN+5owfC9B7/ZVU0vEVMT3C1BKgHaIdKqWNfYj5+gwi4G75mKu
         RQ/0MJ0FyTh9LNyYrMqZICesrC6cxDZsyXI4H0sv+slg2VzTKbB7KdvNNR197FK17rCg
         kMY9bR+7U76MH897aMUjOoCX+xV2bj61Uiw4hE5xROhUaX1Xa3FayFG50kriYk3Oym4K
         HxHD3xEQFjOX7RCO/nIhkVOptqcOa3TMtKxiTvIirtGOpSdedbRTEVwKBV2jDFZu7dHx
         k4gmS6aUy/d7xhTdTImemx7IiKp/930k2lCYZgBINtNtb5D3Rk4Tm0hf5N0fznUwWXGw
         Vxcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798181927; x=1798786727;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=26j886R82dgM/eS25D17pNZ1Stjcl8pU9K9wVpRojv0=;
        b=zPppn/c9/g5E1pMOV4pG4D5+U66pUUk/Kq0Bt2sfF8m0N+USfhxfVTZVRb2cdaWXc5
         U+gZ3Cd+N1BkyCOtS2PvQ0tg+TtqkA3DmkcxbNIG557oKmu5CJYGDUg7XJQa7eGQ4A9M
         itZgJBHJqoDwCyHoyNyLRhou6YQptInYcOdgKvbbS7JyS0PXIwi9S9e32dGzI8i3Mi8S
         U39Kg3fvs04Kkk5lW43+KJhRDzIQVTNRnRapWyEIjmCPrXb8sqOS99WM7KNEfCKSw+kH
         8oLM4wRWwNIxDeFpMw22UmVcpGkVZfJ6mKoZe+6+llASZ7ZHqaLjQgeNFKXRcdK6cMm1
         aJaA==
X-Forwarded-Encrypted: i=1; AL+hErHZyYCWl8ySYRsKLvUo7Bt8mun47OFUAP8vLlnIb84mgSbs6cTTZEYjKW7VPG0ZKSoTe/DJHNQX54dB9cFYR2I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX2oIoKPl8xz2gLYO+UwZCvbchjiGxTW0IhVK7EbDety7MPmzS
	RU2h/Y/4CkN542pGgFhZAYWOGWVZHP6QphQm2wui1nWxyQOhiynpnrCWrZ7cH8Avm9w=
X-Gm-Gg: AZFdTZfV0QYEX4/f80jcLCIXrs/Z+tjp0E5rLkygS+fpXXxveWDmubP+dfwNzKFNu+6
	0x4jBxHKx0D/aRp9xh2p8bE4TY66JMCV8/SsWN1hJ7hnSIk0MndqFBEnGLdZ8x4V1qxjIPDS5iz
	PYrl1qaiwtFb0mgm8cXyIM7nebxmJQ4CQYHFpPVWO+fmgIEVZoH0GEjS1koNHfKINmEzLK9Cj8s
	BSM2SGCfweVrzS7aHoSxWxauTygppuw46BE1YqQ4FVws+GZ0GyvIRNhMB98m94CtclVAPEuqy1Y
	ZbIoRq9IISf9Rk6DuNnJUDqv2cs2DbCYUM2ih1/OnPuphjQWCurFvQkHpe9Kg/xuWKSLnLdOUJJ
	LkO2UEpfiQ3lxZTEfwZ9UJJXLAO4QUYm6SMNr6MEWNbWjB1DzoUOquAR9XSfSpNipO5Yt9FsEZY
	WkViom7W9BMAUpxfEBSC9JoSvRSr7rYtjcOyKQdwSvNFdD/kJ49rNa3/3/bmi2IQjCwcbmAkxkq
	slK/spHBeVsQ5x15S4hlijkzBKk5xD8bQio6Pb260g5Z8GTba+kiuiWH4CacVgFxpwNtGsLK7ui
	IrP4HlDuPz8sHOLu+GG+9SigpMAwVTl4yoF+UYR5ZVhX9P0Iy6rz/uVhRA7vMUpaM8/1+fRwD7H
	P5VHfzdCfE18I94jzXBbFHDhhmVhNLwOm0xkx9AylX6i4sg==
X-Received: by 2002:a05:7300:7312:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-38b27835644mr14254704eec.26.1798181926445;
        Thu, 24 Dec 2026 22:58:46 -0800 (PST)
Received: from LAPTOP-NTHRMJ1N (dot1xs1355.14-192-19.wlan.ms.dendai.ac.jp. [133.14.197.75])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm57222872eec.17.2026.12.24.22.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 22:58:45 -0800 (PST)
From: JUCK-Kurohasu <rinkairinne2.28@gmail.com>
To: linux-unionfs@vger.kernel.org
Cc: miklos@szeredi.hu,
	amir73il@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	"JUCK (Kohei Shimo)" <rinkairinne2.28@gmail.com>
Subject: [PATCH v4 0/2] ovl: keep one overlay inode per upper inode after copy up
Date: Fri, 25 Dec 2026 15:58:29 +0900
Message-ID: <20261225065831.1110-1-rinkairinne2.28@gmail.com>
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
inode, when a lookup of the upper cannot find the origin of the copy up:
in a mount made from a user namespace, with a lower fs without export
operations, or with a lower fs with a null or conflicting uuid.  The names
then differ in st_ino and do not share flock() locks, POSIX locks or
inotify watches.

Patch 1 does not hash such an inode by the lower inode in the first
place, and patch 2 adds a selftest.

Please do not apply v3.  Its patch 2 can lose data.  I reproduced it by
adding a delay before ovl_get_inode(): a lookup of another hardlink of a
metacopy file reads the metacopy xattr, the data is copied up through the
first name and new data is written, and an open for write through the
other name then copies the lower data over it.  With the same delay, the
new data stays intact without the series and with v4.

v4:
- Do not rehash a hashed inode, which was not RCU safe (Sashiko).
  Treat these files like a lower hardlink that will be broken on copy up:
  they are hashed once, by the upper inode, on copy up (Amir).
- Keep st_ino constant across copy up in these cases (Amir).
- Also handle an origin xattr that cannot be stored: noxattr, and
  symlinks and special files with userxattr (Sashiko).
- Drop the metacopy patch.  Patch 1 fixes that case too, because the key
  is the upper inode before and after the data copy up.
- selftest: fix the review comments from Sashiko (detection of overlayfs,
  use of enter_userns(), leftover directories in /tmp, a config file,
  explicit metacopy=off, skip without metacopy), and check that st_ino is
  constant on copy up.

v3: https://lore.kernel.org/r/20261214121529.1640-1-rinkairinne2.28@gmail.com
v2: https://lore.kernel.org/r/20261209140952.883-1-rinkairinne2.28@gmail.com

Two corner cases are not changed by patch 1: a metacopy file from an
earlier mount with an origin that does not decode, although the lower fs
can decode file handles now, and a symlink with userxattr,index=on.

Testing: v7.4-rc7 under QEMU (x86_64), with lockdep, KASAN, DEBUG_LIST
and DEBUG_OBJECTS enabled; no kernel warnings.
- The new selftest fails 6 of 13 tests without patch 1 and none with it.
  As an unprivileged user, its 3 user namespace tests run and the others
  are skipped; 2 of the 3 fail without patch 1 and none with it.
- The tests from v2 (index=on, a lower with a null uuid, a userxattr
  mount made by root) and the reproducer in patch 1 pass.
- unionmount-testsuite passes with and without patch 1: --ov,
  --ov --samefs --verify and --ov --meta, and with a ramfs lower (a local
  change in set_up.py) --ov, --ov --meta and --ov=1.
- Not tested: fstests, and the cases where the origin xattr cannot be
  stored (noxattr, symlinks with userxattr in the initial user
  namespace); I handled these from reading the code.

Tool use: the code changes, the commit messages, this cover letter and
the selftest were written with an AI coding assistant (Claude), based on
the reviews.  The test results above come from runs that the assistant
made in its own sandbox, not on my machine.

JUCK (Kohei Shimo) (2):
  ovl: do not hash non-dir by lower inode if its origin will be lost
  selftests: add overlayfs copy up inode identity test

 fs/overlayfs/inode.c                          |  54 ++-
 fs/overlayfs/namei.c                          |   3 +-
 fs/overlayfs/ovl_entry.h                      |   8 +
 fs/overlayfs/super.c                          |   2 +
 .../filesystems/overlayfs/.gitignore          |   1 +
 .../selftests/filesystems/overlayfs/Makefile  |   2 +
 .../selftests/filesystems/overlayfs/config    |   5 +
 .../filesystems/overlayfs/copy_up_inode.c     | 319 ++++++++++++++++++
 8 files changed, 382 insertions(+), 12 deletions(-)
 create mode 100644 tools/testing/selftests/filesystems/overlayfs/config
 create mode 100644 tools/testing/selftests/filesystems/overlayfs/copy_up_inode.c


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
