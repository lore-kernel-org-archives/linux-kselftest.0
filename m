Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298298;
	b=jzFaECoECiczXrOMWS87JlkzBqX5NinfnMI0iRCvo8r1p74yQeF/nOAzVh3NI6srWbld
	 ZO3Fa/WWHBxVH70+xdvFmBwV68CC2aLo4emaawGpCfqfkl8i2cAqjZZ1e9T+pyfkSe/zq
	 jKmNJSsQ9LiSXhHEEmotGCRX6hGaIrJ5/+Ozu7TxiGgTEVvyfNNsYELyJkeIfidaHfZHQ
	 O+KTQMtYpEADr23UvPBmnxOHVAfoQhq8WlBta4l2rFYJzbhBVkJx2QUZ96yWa+YyDMn49
	 TNxuGQXo2+cmCzNaJ/NeYIrCn6UEiwvGlBWVPV01zwG9jHlfdjNRhceJRQKoLaGuZNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XbLWH+VBd8uEE4tXPsCaw4yZudspcvI1edbxllAV1Zo=;
	b=e1aqQNYhX/KJyGq94sw9FjjX21k670/uM4y1IlYMNYfCYWJTxY9FWzUSuWAmU7PnFBPF
	 7yphBYQBhdXj5hTnRZeaeUlffGaaJutKkKwJuZabw/f9GM9p4Si8NdOsTT6p/inFmAJKl
	 PfZyBGEMU4xNRCzmEM2wvOjp799g8cQgMxzhoZ/jWCWSxKyvoaIpZlff+52jVE51WCTo5
	 LDEW3fLGI1qFuTJ8ZoyH+H8/X4uzOMzoquIKDJEPkbdMQlYr/7UeXwiV9qWuMBHU8IadO
	 LavfdG7TWdbC3X5rbPVo4/xuLwzk5eV7dPxNHy/+UfziUvHDPQxpKEOBM5raH9ZfrRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OqA3tM21;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2082B606A320
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 15:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2082B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OqA3tM21
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so32322385e9.1
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 07:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298296; x=1798903096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XbLWH+VBd8uEE4tXPsCaw4yZudspcvI1edbxllAV1Zo=;
        b=OqA3tM21tQ2EaSItJrBMe/Bk9uhzrMKymtm+4iDdJS6PzADafxSMZt+t+i5HA16eRm
         qHS8lu00ax+F7lLO3cWdTtsrGkxezc4JNGd7Yyy9GEF3D3mD7s+nzqyJaR6ugCqF41i2
         im/GCd64/lgTATBVnWWa02zmA+EApQqiW51+YagO5+QRozio5e4xzWIaKGqivCqnmlyE
         4Wjyry9nFZJHJKmFovIViX744EuMxctQW3xOsxru9GTHdhcM0060iEZB+ZhPCyDetBNz
         piKa3btexPbfMW7X+RJ8NdLXeF4jc4hnYwrB++m4hy5sewwIAV+v5VJhUYV5JLdYLKLz
         O84A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298296; x=1798903096;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XbLWH+VBd8uEE4tXPsCaw4yZudspcvI1edbxllAV1Zo=;
        b=RejxnZK8wgK4rgoxzZ/qa/nT/r7wS+RbG6ePSc39FgN5w3KQ13KAi5GUv8HzHQKhsN
         IsHX3wGxT8n9ElYx2nU8WQ+RAjNqAxir3QTys4Di3E0rdb1MVpGuDhlG0KOaTLlicLGz
         HaKF+T/Pkc2PpqM/2oXCq+lDbXp5NTMUeHCktbNKytibAwK7R3gOHLMqoK2aoiY0rbQy
         cpDdAk4MdSh8/FKkev9b7yJ/eHgcu34B+9kck128k4AIgQ0k57eg8VETLIi6z0sVranJ
         MLrPwCEE2UnIfdULp+EFPcTsbu8lJZyuVtDFyBCDt4LkuqZ44NidQZbotk5bZNzuSe3+
         QYrA==
X-Forwarded-Encrypted: i=1; AL+hErFhXfS5VqvgNiWzLKB6vlBJFzMnHT4YIQ+otZn80WjUFWNGhOamFyPw0p1MCd0WW7Dwg2ftW9oPyIWVyZ37g9g=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6FHCA1rVlsXE87YKIulWGgWI4RC6G31JGmz95UNVCxF7R+x2i
	y+4D/PmRVzsbfvVh4oazHexD9j7BYoNXmR4joj+R19NaDsRBJV9KxjDUyrtuKMmW
X-Gm-Gg: AZFdTZcaVOMjNVFLoYabB0wcZDWKAvG+Aan/73d/QlWYjlQD0VJte5ztAlvBFJRxvj4
	VezbbN44/dUk5iMQAFm4pjV9O0ufx9/q6T9Atbbz+t+BDrxEOUOHhXgtvJsS/94dhPwR/VQKQOk
	nA/3cTXUhJtQRTJWbxnfovzk6wLZFrv7WUQVVdyTm5ogAYcqcVYfg2ff4mpevXIVwVEpw8dXORx
	i43BHBGNBWKLH22wse15agz1/ofa8Whx6tn8JqjNHFWE1GawZe+UtJFvJ0EDuyCLe8S+4Py58Iv
	X82M8d8PiUkvkvYl9ZDMh+z3qfc83CiHkweaW1R1boeXmopnKEWus+afdHVpjt9OC8RNApidefM
	ZfPq7f6dLLdSVhO60Vjtybg+TEVy2LKcm+xyT7Yr0JN8nVZaYJYJFoQRre0TJsh5qx224KO3wiy
	hNYS9XRRUlKYIIy7s6fvH13rzNXUCCEkXPX1aTeENFJUtsdDAHwzImCHo/A93eeDVZ66v1f+Nyl
	c3lCjw+fe6pAxz90mwwIlDntWliC/8N2i4gp66x0gcNsj6r+dJVZfAQWtZNRZOE9mP6p+M5SRwM
	xDj1aHqEAhPseire7u7qNwqqpY+827ghG9nD3Ezd2mM6QYaD3jOw/hmikLDXD7Z2BCnXxAnJGiE
	gggDDGdSmrRsRkis5+BdEBxPn8fA8e2Rz9wMh
X-Received: by 2002:a05:600c:8b84:b0:4bd:d20f:7999 with SMTP id 5b1f17b1804b1-4bdd20f7cf6mr209644625e9.4.1798298296493;
        Sat, 26 Dec 2026 07:18:16 -0800 (PST)
Received: from al ([2a00:23ee:16c0:366f:c8eb:bfe5:8c68:930c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm516908445e9.15.2026.12.26.07.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:18:15 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: "T.J. Mercier" <tjmercier@google.com>,
	Yonghong Song <yonghong.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>
Cc: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Sumit Semwal <sumits@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	Qiliang Yuan <odys.yuan@gmail.com>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	Aaron Lloyd <aaron@iterationlab.io>
Subject: [PATCH bpf 0/2] bpf: Fix retries of the first buffer in the dmabuf iterator
Date: Sat, 26 Dec 2026 15:17:59 +0000
Message-ID: <20261226151801.371978-1-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Aaron Lloyd <aaron@iterationlab.io>

When read() fails for the first buffer and user space tries again, the
dmabuf iterator can leak that buffer or output all buffers twice.

Patch 1 fixes the iterator. Patch 2 adds a test.

Aaron Lloyd (2):
  bpf: Fix reference leak in the dmabuf iterator
  selftests/bpf: Test a retry in the dmabuf iterator

 kernel/bpf/dmabuf_iter.c                      |  1 +
 .../selftests/bpf/prog_tests/dmabuf_iter.c    | 20 +++++++++++++++++++
 .../testing/selftests/bpf/progs/dmabuf_iter.c |  9 +++++++++
 3 files changed, 30 insertions(+)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.0

