Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798788214;
	b=Gu8hs1wYAGUDCS3S+Z2SrzTJWgPiXf+TNJIkLr/Lxh+La/OgB40j+TBBM1YAmTYgOXjO
	 vQAD5Q8epujzTHjSj/5yEc7WVZXtHhiHQOI0HEuMjhxCY9HEiQRKoWq5KLvd1gLIrp2ZY
	 ryLtkx+xvrzRP70+8bgahp3GbgHsIsbZGPsC/j30+JIS7KEBFFiDXc+D3xOLPuhRlX9sl
	 gdBabmty/JM9j9mvU9ufHOHn+XjcUyyjEvbBzlxOBPUoo6IXee2UNdbyv6IWONX4VZLFT
	 e53ZYIOTAv9iGAUhWUS8G9zBq4jrILXtVGzkskXsmPXG2+UHc/9EKalchmW6w8huy9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798788214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vdaAkoYqMha5bPCqNpBAq56cge7QAnplSLHL70/20ak=;
	b=4PiffhlzJPjWp2lELI4tNtl2eK78zBhaoEj6M5USGoMyU1O3LJMK1mJd5cQSMp1PoZl2
	 ZmeNi9UzRh8AOadFTdboFun0cHIJ7LNp7jUsVWpzlNjnLgAOsGCjx1mh8P4uZzSyc7RQ0
	 ZM9xL57zyZ5Rwjgwob409gqkMJ6oxqsVZVE9kzHZhOZbXZMy/77t24ncUXJ+eGlHukQHd
	 RbOJ8MvK/qNq7fWng0Ho3CVEf0zIWRV5K2nsRbZkxUr/Ayt4YIV4xyxECVuroJehlCAYW
	 SN0UkdfD2lueaDel4y7Y9sXBodKWjzQuaG5B7GToTP2LWIWII9NJLrw073X9d5f8wkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ds2yQAXI;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77300606A31F
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 07:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77300606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ds2yQAXI
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1ded16011so4393236a12.1
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 23:23:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798788214; x=1799393014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vdaAkoYqMha5bPCqNpBAq56cge7QAnplSLHL70/20ak=;
        b=ds2yQAXIXksSAjd633rB8+AjBqSZZKzIkQLw3Eh+Kge2ldxUY/JWzwhx9TVb23gS+2
         l+zJ3FOr6BAAfgkeSp+MxwrGPjCZm8JH3zmh/VUHu5CwRDv5C4Qbk5HXllugeezf6i8q
         Pqg84rRnefAXSTY+f4SZL5PQzQXHk2aA0tdTk2FeOhNHkpBy7g3yCtP+kHjIDWp4XXEy
         FuhpIj/8D9WpYYKdpB66TVq7nHX1z03G2e/mdJt6B3c0XMZvM7c+GKMvJsAJykLl0zAM
         i1ESGjNzCBqx2DdUgPRKvaI9ua0Drqg/RE3deLB82WM60zQ1RQGwFwaBdX5/lpYf+5+G
         N+PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798788214; x=1799393014;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vdaAkoYqMha5bPCqNpBAq56cge7QAnplSLHL70/20ak=;
        b=RFD/HKD3cMkyCyvTar05oC0FKFhCMtX95nP6P+UrnRrENj2QCX5jm1nhFI/vpiclDN
         bSGYna0+dgIn2Lt8e9SO5zAX2HSUfiOdfp9h0PzUZRgdx4sTR/og+/UU7qBkEhWHdE33
         0DeJODQHRuxna7QXLj69Op96+8p7w01KFt6gQhYFPTDMiBQAtLJAb9amPZofvI1ULEu+
         Ds+/Wr20SMK328SkMt8a0TAGM074M70On2xMz+ey28hAA+fs0Kr/NOJo4nLwcneGxIKC
         8ZDBRSdwjacLk5H3rbvOXcPGJm9FyQlI5bQqwzfi9ReMTBlhLRM6vMJ1pZGgLEdzfUiN
         409Q==
X-Forwarded-Encrypted: i=1; AL+hErEpLGrlcb3T++QT8ayNmThBlcYFb5eKFf1BWrmcykzMrjy5quU213qH3WS7HNxUfHHs+Y0naMR5GqmDDq7Mlcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyPom+wrVO8J1Y2be8U2804wn5HJaGCtWzlxue5tCET1JITdkK
	J9xOopBE43AtCoRPb8jFQ8jB8hTKj6UQ/67etF5VZjhC2Uqv7U/9BIXt
X-Gm-Gg: AZFdTZcD2nT5YlnF6sulsC2MMZ+DXBru0MmLex9rMChP6012mUI0pWPWDTgQm3R2zcU
	d1AJnL4AN4OXS+fAIkXPSEoLFiCl92++3hZxDJNW/nyqnxLRXN+092dGiAL2yvggdJ2ss87zk1y
	9XeEYFSlrFYgF1y1sAJ5uNUJZsb5FXTs//7WWtJc/qOcgqzNmbkNZ0IPEIsXiGDOtU7caE4RWlo
	g+DxtJ66S6RDs675pw+anEmXtW1O9LlFqYO9f/68I6rGzmXejykYOHVM1hD6LDOlWfLxLgWGPT2
	OQPcIqLBqIUy3gepzdhxwzf/CmTbAZBpcXhDGCVLOmdM3H0F6m4LAR64Rcl6wff3sPIm/rMoRk0
	JYAEa2zb6b8B4PeOzCMKJ7S2jq6JW/AdprHCSHC5SFZozqiHr7T2Gk/DSegc8adWaVx2QXlBQaE
	bu5cCJSt/sJ+VevhYN9+AnF+X7HfDcuq1vCiaBElLpYgZRy1WAhFyNqbQdwy1P579RShH8WkfPU
	H2tFgW5/Tr+gBVQF8Fuv1GrQZ/BD3La37XHmorULkFeKoVBA9OGzU4CFxETv7XqlftOSoxCxMfm
	8wHMTvJ65nlLCgtEKdWtRVvKaKsoLpMZSLSsLW4vjOdDCfr/7ZnM84R+VoxDWw==
X-Received: by 2002:a17:90b:2645:b0:3bb:9fc6:2ea with SMTP id 98e67ed59e1d1-3bbbb49a685mr22788525a91.46.1798788213670;
        Thu, 31 Dec 2026 23:23:33 -0800 (PST)
Received: from ntust.ntust.edu.tw ([150.107.57.68])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm52187373a91.13.2026.12.31.23.23.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:23:33 -0800 (PST)
From: Kun-Yao Lin <alan.lin8901@gmail.com>
To: brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	shuah@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Cc: jack@suse.cz,
	leitao@debian.org,
	Kun-Yao Lin <alan.lin8901@gmail.com>
Subject: [PATCH 0/2] selftests/pipe: test anonymous pipe semantics and packet delivery
Date: Fri,  1 Jan 2027 15:23:26 +0800
Message-ID: <20270101072328.1230348-1-alan.lin8901@gmail.com>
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

Add 14 tests for anonymous pipes alongside pipe_bench and the watch
queue tests. The series is based on vfs.all at 66b5b31c09ea. It leaves
concurrent byte-stream integrity testing to pipe_integrity.c in
Christian Brauner's pipe locking RFC.

Patch 1 covers endpoint flags, EOF and EPIPE wakeups, RWF_NOWAIT,
ring resizing and packet boundaries. Unlike epoll66, the EPOLLET test
puts a thread to sleep in epoll_wait() before the second write to a
pipe that still has unread data.

Patch 2 checks that four concurrent readers receive each O_DIRECT
packet intact and exactly once. Each reader asks for one byte more
than a page so that a read crossing a packet boundary is detectable.

All 14 pipe_test cases passed as root and uid 65534 on UML and
four-vCPU x86-64 QEMU. The same binary also passed on UML running
the RFC kernel at 1bda3c86d0. On the host, GCC and Clang builds each
passed 50 runs plus 10 pinned to one CPU. QEMU fault injection caught
missed wakeups, incorrect buffer offsets and lost packet boundaries.

An AI coding assistant helped draft and review these tests; all cases
were reviewed and verified by me.

Kun-Yao Lin (2):
  selftests/pipe: add anonymous pipe correctness tests
  selftests/pipe: test concurrent multi-page O_DIRECT packet delivery

 tools/testing/selftests/pipe/.gitignore  |    1 +
 tools/testing/selftests/pipe/Makefile    |    2 +-
 tools/testing/selftests/pipe/config      |    3 +
 tools/testing/selftests/pipe/pipe_test.c | 1081 ++++++++++++++++++++++
 4 files changed, 1086 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/pipe/pipe_test.c


base-commit: 66b5b31c09ea1810da2b587e542bbc679879d03b
-- 
2.43.0

