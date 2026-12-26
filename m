Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312764;
	b=vBofkeGd25g9tF0TKHb6HAs2lnKrOSoXzJrdN9kMQiyoPi3kWL1e7g1VbrztjAF27xjz
	 ZAeO8Tp6gkYsiOmcz2wYpt7HteniOBztNQ39X/gwLUr+t3P+UVNoRRpDmdFGQO0ejet/4
	 vU2oBm/oThrqjxzfL3LQNwfxM/zMo5ALojxkj+vqqZjLlihOEH38WiiG0q13f7X54aZn6
	 5Etw3GrZentR68LoiOBMfgSDQn/v8MKMv5TsMG5VcXbNJoAPxV5aQTXQjNTR0m5qg+nxQ
	 HHnx5aEiWoDTdTq5isR2pylAMzvy2VeaWiL/WVZ5lCI1tDMNNeNNwEXR+BikG5eFgQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5hPskjxUG1/wO+AO27jqqSF/ILhvMwP9Tjg1/Kp9Nug=;
	b=MsMuELePP0jqF6cVUUoVnElYwg/p1vqp1XX87C6jCT+NimIJuo1xVpZUwOqGvt92+Moc
	 yjyFtvZj/fyiHvy4+4q2BrYXUqF4KA38fMvHW/e79p9SxUhghKaxolqv+oyBeqz4kL8XL
	 eM0xHAewPhq/anjafHacCUqFXDsU96XkYR2Dsu+BV5xw50oUQyrYl3dSwFNGrDKpmeXAD
	 4VAKYuexxj7Um3gwbfU+6DRFDASpqSP6caa1tFoZDql6jFsdzFmcpy5ShSe5UhR1FtWP6
	 h/XRhnhiyg6AgsCfgSeo+7YOcObA15E4p18OHgZBMwwv7sA/0OC8HiL8tPghzIXJ44Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvxQAHd6;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 861C2606A31F
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 19:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 861C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvxQAHd6
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f151f8c807so1682549f8f.3
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 11:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312763; x=1798917563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5hPskjxUG1/wO+AO27jqqSF/ILhvMwP9Tjg1/Kp9Nug=;
        b=CvxQAHd6fcLBw3KPoNJ1PIil30qf5M2QzYD8mimwyPIS/fzS3tUf0HP3jlqmkbIEWn
         tbMZr69SaRGpOcoFmTdNfYvzzf0PLJWtspQJhLrWrsylFzNjtsoyP4L/99FmL2FXEfOO
         LbjxPlh77H5M/A8FWAv8j9mpuLBZUGTgDKD9exAglcGmFEXCHf0+aL3yP35pf0CAfeFg
         4UiNO2dKwcOrZ9nwwBRQ1z2Q4M/ZhuKhfZm6VfBCH5zy+9s/tWRsWZ+qKteYvLmzXgLP
         Cs7B652EHQfd1wcXsCivga2U7XoT/8EF7l/wnKINused3hWNSITjCpj7fPM+BPpI0H3d
         YPQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312763; x=1798917563;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5hPskjxUG1/wO+AO27jqqSF/ILhvMwP9Tjg1/Kp9Nug=;
        b=hAvcHenbzCv9AEO4dypAZ66jlLJ0g0f33Haa8guUPoJi3bEd0teAswZEge3AAyPJVM
         JyH33QmES+f10Aq2pbQ5DoGyOCWP1wsN//312qXBOpCzFBYehMe663RYgHIIs2bhd4Q7
         w96WyA2ulV8FwdUIfLlSSdZgXx5TDlwntB/hYFNCmcBu+MFMudzbW9PWJprZnAZpg+iY
         aBxgwoOuaHuXQD2HyLmLEY+hqRgmHIpkM0ByK7R1mtdOm4Ra2vO4J5WH/MHUPsweTh14
         QAV2CNfmWUT4UyVRuEr5oO35P9Nd+R0QGQgPoOGM8vSrP9P7RRIohdXB7lwGkxhq165V
         nn/g==
X-Forwarded-Encrypted: i=1; AL+hErH7KhiYG2RgMInGp8wfBx0RchMfFfoHgPDW7nc50IggDX8eL4UsQQy9ExPhu3tBLyawnkS6elte9cdMvQESEUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgdhOGVn/eaIoXLD/eJ9dDvhg2H9CqtFUlltvkX0S1DMLSrQqv
	d2RcE1QoJDJfdf2vnKK3hUkn66zQjXg04/o1gnD7jdooacgd2x5a1y/k
X-Gm-Gg: AZFdTZeFO4UnDONlze9iNFPuojXIMFix3k8CR6a3rq3NTPuYBX1aUYunsST5bYvoXdz
	YyWhrD/Sl2x0bM1GtwqeiPvHJ77tuo+sQ0bxR3NVKR0xTFio6430ZlzaIt6Edmu7qI9r8xm175P
	rImRTU/u4wSBJ73QC8GIhQsOYc0PB5LtpCvwC/YqRHeXfM8iMpgZmG8GNPAqdH4QTgiaJImylis
	bPWO9xZW4rBc0QsCPKReWUVwDEUivkB0Vyj237Fg+SaycvnHXfQTuqzoF4CrjczVZXqWYEMmHIh
	6v/GyIUxB1ddURCyBy3CbKvIHdZIAde/H6J+/k9RV/IRQlJOisQf9EdVnS5aXRUPFi/bQKuCZ7z
	1NtOFWx3z/M2RqomOd1T7OBhlw9861/lJw8MPqag8amVpL8l0VBbramT2l45hRF6v4hZcBbM+xc
	3S3sJGVutthmJpwSeffdxR3dxEZxr3JF55C5gGljJLE+ltwwRYhBN6fGy/yf09rGhfRV5X6HKYl
	5VonpD5dhkP1g5GnPUS9AqC80ddFhWzCp+8LRAGL+o7XyfwiUSUPzPYFJbLQ/BVbz0y7V9YnQws
	vV+zYmo877VGJVBKywfNQExvVPvJsXilR7+nvlKo8lO12aGmEA3oTO+xHuhaykW5Ku1tkCU8o0E
	36FuoBxISqHahA9IuyGpGoMJ7rZLyipw2HD+YqTBG2RX7p8mMeFEdGFPc
X-Received: by 2002:a05:6000:2403:b0:4f1:5df5:4801 with SMTP id ffacd0b85a97d-4f15df54a37mr6358231f8f.17.1798312762845;
        Sat, 26 Dec 2026 11:19:22 -0800 (PST)
Received: from al ([2a00:23ee:21a0:712:7c93:4d67:a40c:a0df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm42087355f8f.6.2026.12.26.11.19.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:19:21 -0800 (PST)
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
Subject: [PATCH bpf v2 0/2] bpf: Fix retries of the first buffer in the dmabuf iterator
Date: Sat, 26 Dec 2026 19:19:04 +0000
Message-ID: <20261226191906.37326-1-aaron.ilift@gmail.com>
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

v1 -> v2:
 - Patch 2: Check that the retry reaches all test buffers (T.J. Mercier)
 - Patch 1: Add T.J.'s Reviewed-by, no code changes

v1: https://lore.kernel.org/bpf/20261226151801.371978-1-aaron.ilift@gmail.com/

Aaron Lloyd (2):
  bpf: Fix reference leak in the dmabuf iterator
  selftests/bpf: Test a retry in the dmabuf iterator

 kernel/bpf/dmabuf_iter.c                      |  1 +
 .../selftests/bpf/prog_tests/dmabuf_iter.c    | 23 +++++++++++++++++++
 .../testing/selftests/bpf/progs/dmabuf_iter.c |  9 ++++++++
 3 files changed, 33 insertions(+)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.0

