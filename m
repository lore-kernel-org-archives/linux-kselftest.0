Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987660;
	b=4PcKdcNMnge0NroM1u6W5nVM+HdG9jz2bFM032/CUit5D6Wmhg/BObrtb8DeazElSVYB
	 ykn54QJ9dMXvRs+40N3oNHb0cKO9bRhmTccN4PkCDz8BO1cs23/6db5MnfzWi5gpT1SUv
	 mr8IXlMQMFnX58rS2Yq/1XmSx73dwdYMJX5wR0jIhTWywNfqMgj7POrryJiVyvQN1xU4p
	 nOXaP4vX0ggNN/wzI1LLTQcFHpONWVYaI3DqBsrsTa/QecCjWt69uj+LxhR1TD+PoVT6q
	 0M39agOOSlsYVMoEJ0wubfTJO+u/gU7MNQrXYBS91ii4k8Z2K3gFfb2kNXfOBebXfXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nthtQj3o/Qs07frerH95DKkqj82xjpLwKNu8DoPW3ZM=;
	b=ygW+AZb1bQTPxM8ulLqaVPQAMxAEB10XL9XU2UjD4es/zTjeXj3nEOwd2ZT+MAuYFl0O
	 VjrCIoWc2JI9rg0SLSJEHxMq4XrNREMtcnGyNuViY3YCSEiks2sro+xrHr+UIJnJcYih3
	 Wq268P7fLsJV+gVFFQm2316zNDgnGTgeCzl9FYmWrlfPF6QqeU8rN8AluTTAUUk09an6u
	 M47tLzsG51LLpQUvfAJXf5FnSA9gFKsQ79MVdjVEjJ/ZIDDSB+KzfRCIS+2RdZu1FcAoZ
	 /d8/7+p3aOQhSwJShecdRIJ6D1bnYxADG9Fbrj4OAYZbs2h1V3ZSh8lFRMiq4L15NmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9tthYEZ;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52720606A325
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 21:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52720606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9tthYEZ
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so8434334f8f.1
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 13:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987659; x=1796592459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nthtQj3o/Qs07frerH95DKkqj82xjpLwKNu8DoPW3ZM=;
        b=M9tthYEZOMKpX15KadTAvIKD7mjn2vBUcNlgYbC3jaL6z8U8n8Boh+iP6O3vpCot2l
         TUAku5e9iSaYCkVS95uhSTf28/dn2FsYrodj+ih9lzAtStEFwrdmEIF13oXpfA8u43wJ
         K2BewyME6HvcP1BOzJwfUUwiuB74xoh/rgHqmKnwdgDbZwjQQppGmHjzxUzfxlwzX97W
         5qAG8qvlk/OQ3w4RVp6QlIVgcOM1Ky65bw22pozw4Ye92HIhS8z6jrkmhJh3Zi7N86Hy
         K3y2k2GynjJVQYY89Y/N7vtw1boqDkMeBSi32EMX+PDIYHbhAD5rb5hJE9pHy2YoPcPy
         FdBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987659; x=1796592459;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nthtQj3o/Qs07frerH95DKkqj82xjpLwKNu8DoPW3ZM=;
        b=zru80WTatMEx9Gwu8mMxaO/tRYIVzqxZyn1X6P1z2z0PEZ57jt1Xp9P2NAEBYptchd
         OheVxNhmbO4swFKDKMtPRfQ44k3g02+N3Gkw99eJq0u8lcIt+eRWrNH9xd1LsMyNpqDv
         SbTaFV0Z4ZDj8NJoLhWyIycrcyPFy9xipCRR9x5VMrBC3srEt83dl9UFfqiN3VImuNuS
         A15S6kGs0OPI/VJybOhXVqBJpZCf0+m4zJ1puwSeDg6L5adyMkR6zNtOmyb15hAGZF6t
         5kUw+drzhIlUidE51V8stcowmyygkWkNnDwDcuZJQTAvAeU2l+oDSKDwT99jlL2YTkns
         hEEw==
X-Forwarded-Encrypted: i=1; AL+hErEegHexZDuSx1nRPayl9jU5Ny1d96qIrwirj1q+YkD2chcuiMkY7PAM4IhmTKnWs/hqbDzsGLrF23vjGMPrfb4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+G5SUy/PCZ/rYe/AWfbV3QvC+1sZUR4DbWcKgpRjYEsNWqwbkT
	dahugPn/YJNnpcgQrWYfLiFV43YuSB4N9ECrErmZPJzi+4lAndwnVLqF
X-Gm-Gg: AZFdTZd0wq9gGhTu5ZYnWRZL66IjYm2Iozh+dMvzg6LygFH+HVZxlFfwtDXL1C5FkQp
	EtufP8hZKYopQAe/ZUlWlvf/9P0j4X+/ODU1rJ3x9a7ZhgUlw0NZh2oXllTk9TquqabqUpfNEfb
	6f+3J96nxytnRB1LD3/y2vsO0EHjcHzGRps+pp0vxLO3hRvtoC+hymeau9xIvYmieZbIjy18qYm
	TkQ5lsOTrukvIUGAbXsNsZS6KWeEsZCLRIwibPOC+oFqUm0i/wgRFJzmv8VM/nkNKC6I8+q/aOV
	Qf4ZH+29x7/tsLF3us33fVF1kmP+bpdvWnMF0dPNPRVcOK+HxPuv6L97NzQTDnZxwqLPvzBfgSF
	8hcq7ZLszYQerhspzkmnZtyxmXh3UpLp4nN2zm/1S8b1DvBslXSuw/N+zdkmiMa5oXurEt9SEie
	LhmqbG6gZT4czfXirvEuBN9v8EEV5mHbmXSPdlIk9TL2Lx7+SOvmBX88dqiLEEzV8jVdzpSbSFC
	rY1gMTubQNBXnkjxkmxH1OuykAIoWJ19YnirX6VdwH61uoO5dIo1jx5FnasFdwuNt5uEqB20LTb
	XV8/uHkFWgmvRNXaJ8bXWISYUX5cl3GxnG4aiGFkL7QcyQCrOsmQHwaOxxdabnGB1y1QAabJjpi
	2WPuvq3HeerBnKwGgrHCSSaKheKYCTF8jmH4=
X-Received: by 2002:a05:6000:4027:b0:4be:385b:afde with SMTP id ffacd0b85a97d-4be385bb1c7mr20265886f8f.46.1795987658164;
        Sun, 29 Nov 2026 13:27:38 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm61090172f8f.48.2026.11.29.13.27.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:27:36 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Oleg Nesterov <oleg@redhat.com>,
	Josh Triplett <josh@joshtriplett.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	David Carlier <devnexen@gmail.com>
Subject: [RFC PATCH 0/2] pidfd: add PIDFD_GETFD_NO_SELF
Date: Sun, 29 Nov 2026 21:27:30 +0000
Message-ID: <20261129212732.805592-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

pidfd_getfd() on a task that shares the caller's fd table duplicates one
of the caller's own descriptors. This is the only case that forces a
pidfd_getfd() wrapper in the Rust standard library to be unsafe [1].

Add PIDFD_GETFD_NO_SELF, which makes pidfd_getfd() fail with ELOOP when
the target shares the caller's fd table: the caller, its threads, or a
CLONE_FILES task that has not unshared. The check is on the fd table
rather than the thread group. A tgid comparison in userspace misses
CLONE_FILES, and kcmp(KCMP_FILES) depends on CONFIG_KCMP.

ELOOP is open to change. It only has to differ from EINVAL so that
userspace can tell an old kernel from a refused target.

Suggested by Josh Triplett. Tested on vfs.all (7.4-rc4) in a VM with
the added selftests. An LLM helped with the analysis and generated the
selftests.

[1] https://github.com/rust-lang/libs-team/issues/939

David Carlier (2):
  pidfd: add PIDFD_GETFD_NO_SELF to pidfd_getfd()
  selftests/pidfd: test PIDFD_GETFD_NO_SELF

 include/uapi/linux/pidfd.h                    |   3 +
 kernel/pid.c                                  |  29 ++-
 tools/testing/selftests/pidfd/pidfd.h         |   4 +
 .../selftests/pidfd/pidfd_getfd_test.c        | 177 +++++++++++++++++-
 4 files changed, 205 insertions(+), 8 deletions(-)


base-commit: 84fb6f8a1ba91eee3ffe6aa519686fce851a0e42
-- 
2.55.0

