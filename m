Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135228;
	b=3biFiAo2sEODSwrtHTBqW9Movl2DjqSBtsQHBr7afmZeIOvW9tcC/sHPmKiqIX7vt6P/
	 RI4wmU5pOqUdBHp2mAVpKSwCG6KkZqwpEM6t/KNoiPksERMv2RzudYWAK/GKMg+PFEcAl
	 NuBn1U0cE6K+Enr8jzYLHTdemuhyrizB4XUmLtqC2YPtShXhaQtjqRpHEgaVDzaV6Ztbk
	 S/faBCafkcDiV2JpZ6K/lbfJG6MbqaDL/vguSh01Wn4cg/En0YgHNOP3Awvp3xhkFHcpU
	 1F7Dx2QKpzZpfuJAyuMs/XRErDTHAgUnINvarc4WssYW31pnAQhvX9pP/CGZN8tJkSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y0S6D18gk+Wy3aEj7lwuE5btLqzpidwdlVGEEgqHohU=;
	b=ENXW2urTvOhx6nOYvuw3KfsPCaDRuUl5LWFo8S+eGxQBl5vge7q+ayReOZSfHiT/9Tfl
	 ZHGvhfiPmYFsZ99LABgNX0c7nHScJhDWe/1N+mxkOtAKNEFUvilwwZ/DdQ3jy3v9lZccl
	 3pEREn5waLEzXZz8GY/5zY5gtwB/SnYBDHtP31WzV3L5xCmbgYkz11XQE8WKBWea8KQ99
	 jwgWaTtzrwmYHlUrpIVHXC7MP3hvpLFrclnf8A/TnNohoF5uzYyLsMIJMuUSjrOj4snvo
	 D4EgQNaxu3vvwObXh+UTvLEViF/OLPVG2HZYm2sx9fc4//SmpXn38G+XtyxUCsTdI+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uEseRk/c";
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A02606A31A
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 14:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88A02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEseRk/c
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8a070755c8cso5641011b3a.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 06:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796135228; x=1796740028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y0S6D18gk+Wy3aEj7lwuE5btLqzpidwdlVGEEgqHohU=;
        b=uEseRk/cQ4AqNrBOyRTobwvVOkByxsjM4PoVhRTmgPNsEWn9yROASw+BxEBno3ukCy
         5h3D1j5dm4bo//aDjxQci1mw1E3aII+uX/txSEF/zXfbrcYMxL+UYbF+rUESyou63zB7
         KYWPxLtCUpHG3Tk8p8vdyEBCQ7qOq7lonL4t/FD7R8bP8vDYBK5lmUhM0ZY2WlIwZNXe
         wQ7lq4tNtL0SpD2O0XHJQVMWr9Jit0SZBv+NeWUMM9P5coToQBBUyAGxMoU+aM59+65X
         USkmxxtqpaNYLS2BXc6LThG1V3lFFz6LgOpU4DwQNjMf5bEn63STFLxONVSmLW4N6Xl/
         Bciw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135228; x=1796740028;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0S6D18gk+Wy3aEj7lwuE5btLqzpidwdlVGEEgqHohU=;
        b=2PJNkVXJ0ROCWf8ZG+1mpmZnGbbY5DPsI0u5XQF8Fv2sSzdpVDGUTkwLHxGmOEX4i0
         KgW522X3F99TZGkWZO0q4N7Qhvj+hZFxemwPm0mLx73HnVKxhOoWXhfmcPiqNKfrpmrx
         LNa5arwTTMc2bkczW1vQskVetAH9teWlpA6cNlhd9TF/2mDQpYzVrIf91hiMQ0jvHIs3
         aroihfpGIoRhirtRyBRT7HSORdaik0qXenoPjV+VjwilimEZCdWT4Uvu3eh8aLEYA5SU
         2oWwa99i6+skWkLScysnUZQ5rt2GhECVlmq9kWf4V6409qBFE4gka9z/UV3yZb4BVb8J
         UnPA==
X-Forwarded-Encrypted: i=1; AL+hErHDXjehrT+MeicO7AgYHUe3NlsDDNRdo8+echPIla00eoVARSLfYIXcuakOQU+i9viWZw0jQyyPHEX8nyhmsOc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sfSl7yr47BRfIP0kBx6ZwbXp0tGnObF20twDoQp7P2DBl1IHn
	/2NyJVStxgVDqHRzGky/7IP9WVD77O1FltNkCkoZYsRUS24Al6a5MUsL
X-Gm-Gg: AZFdTZfTULbb1DFQWWCoSkRrwGEbMVFJEBLa98BRo0FCKvUR9xJwQqX0wgltDs75zmR
	LM08q1qZFpIBANWThTjs7jQ2Q322EKEIQs0lJS1db3DBU29OMrLpjeIoN+3IGlduahJnj7iOzCD
	0iBnT0EdreGHbmQjd4X7ipsDhVtSHHsev5LtB7oEc+EvM9wneNMMvKzjXSsvghl228RhdSwb+PN
	V/Cd7eVZvnZGsVVYiM38OW6VBSyHOCB8UmFegBBjv78Nkb9Yuvoc4ZyusEJsuIpCwvgJAYde3Rd
	gasHRbJQMhlUIzKpia/+WSzM5KMTTph5ZHFP8spkgWgZVwyjU+Y+kf5tFF5fypOZQEutNd+oYJQ
	juDm3ZeNOCiX5XO5iZF9zq+MWuKq1EN2v5jjU5mZ6NzEKomeh0CxPcXyHGZ0ECEJ0u5sG+u4nGt
	Sa8KW329V6bWAv7E+kIPc3lOiGCahipHD/TEmOnUVjAG+5wOCxFn9nFgkhlQcvr4YpJZxPTlp1g
	KaTrbuMUndZ7bSgqG5QVkr4iq5u7nl1sAtw6Dse4Bq02GU707G/7iHClgfBjoyJHxUppIe858gl
	sTk3XH0sW2l/z7pBsBGUxPuaOfhakKnrDuUWVmLFl9Tt3lkMGCBYzkJo5KB9pVdNCjDwBOu3v3o
	HviJVL8bvZ4TmfKdMA2IcMQ6Z+j7h
X-Received: by 2002:a05:6a21:a97:b0:3f8:87a0:9267 with SMTP id adf61e73a8af0-4014cf529f1mr40274087637.62.1796135227384;
        Tue, 01 Dec 2026 06:27:07 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077944bsm20280798b3a.2.2026.12.01.06.27.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:27:06 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Bamvor Jian Zhang <bamv2005@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-gpio@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] gpio: virtuser: add a selftest
Date: Tue,  1 Dec 2026 22:27:01 +0800
Message-ID: <20261201142703.900902-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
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

gpio-virtuser has no selftest yet, while gpio-sim and gpio-aggregator
do. Patch 2 adds one, driving the consumer against a gpio-sim chip.
Writing it turned up a documentation mismatch, fixed in patch 1, and
two driver bugs, fixed separately against gpio/for-current:

- "gpio: virtuser: fix one-byte overflow in lookup entry key show"
  (20261201024151.872725-1-rongh7426@gmail.com, sent earlier today):
  test 2.3 reads back a 4095-byte key. Without that fix the read
  still returns the right bytes, but KASAN reports the overflow.
- "gpio: virtuser: report the right dev_name before the device is
  live" (sent just before this series): without it, test 1.1 fails
  with "dev_name changed when the consumer was enabled".

Testing, in a QEMU/KVM arm64 guest (KASAN, configfs-next 2e0fad9d2eae,
gpio-sim and gpio-virtuser built in, busybox userspace):
- with both fixes: PASS in five runs, no kernel warnings
- without the dev_name fix: FAIL at 1.1, as expected
- with only the dev_name fix: PASS, plus two KASAN reports from 2.3

The series is against gpio/for-next.

This series was written with the help of an AI coding assistant
(Claude). I ran the tests above and reviewed the changes.

Lin Tzu Yang (2):
  Documentation: gpio: virtuser: list the accepted direction values
  selftests: gpio: add a test for gpio-virtuser

 .../admin-guide/gpio/gpio-virtuser.rst        |   5 +-
 tools/testing/selftests/gpio/Makefile         |   3 +-
 tools/testing/selftests/gpio/config           |   2 +
 tools/testing/selftests/gpio/gpio-virtuser.sh | 420 ++++++++++++++++++
 4 files changed, 427 insertions(+), 3 deletions(-)
 create mode 100755 tools/testing/selftests/gpio/gpio-virtuser.sh

-- 
2.47.3

