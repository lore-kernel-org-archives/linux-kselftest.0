Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298302;
	b=HtKnyoQupo/yhfgJ9jhzom5IaqDiBGnIGUSMbZP1E3l1LsArwhNW+b9LVJeG8UCtaFNA
	 X5QN95p5b1uOtLeIlee5t+ZwcMVCTEW5BMHdhrPYfFp1z/a/2Ons55DcwWm6Ljl7jSY5S
	 VVfcDM1bTNK4su6xpgzl5WVxtpBtOjXObl0NPNqTy1UwL/YfxHy2KI+xh5lWNUVdjWtm0
	 kW/ZbQ1lpSDa8/BhtDUJFZbb0BgBYPJ8WofyxRDFxZqv8x2WpT0KyJXxc2SYnZBRmzhXn
	 nbg3fU0lwqZXZEKtqCOSEhi2wKrIoLykFWdzao6zrb3guCsT7YW8x06Dh5+p5ye6zbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yzvpG1OTgpylyB+xWAPB3VJ8W/LT/Gojjf9SU529NRo=;
	b=qjTknf2m98SbhbCudHwz3WxWZMi7s4RzXW7ojSScv/t2VmTxma10xH/tXDRNQoGbn56G
	 DBNaXaLeDZoJG+PvBcZCYSxm31XlEPBP1g4/vWC6CpkLDRC29pA095GW8OZDjDTfp81za
	 +GgYdktCj4iD+WIVYTLJhdeWqjAH1Cnmcbw4hACCEZyPaYgkkSBoeaOda1McElctRtzzq
	 edAjVfti/WGK6VWX6I3FcNL/RpX/xyVLq8jopXM88qasMOm4cfZrnpCcSp2T/8FD7ilCm
	 ObEx6yezoLDonTAXfTLrhciGi32xFSAXtafAxfqJw3KK9n8+oup06e3j/KLFDNnSiZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03UIDzvw;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B89606A320
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 15:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B89606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03UIDzvw
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so37468805e9.1
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 07:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298300; x=1798903100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yzvpG1OTgpylyB+xWAPB3VJ8W/LT/Gojjf9SU529NRo=;
        b=03UIDzvwp4yV2S80x4Y6KzlL3a7fJklvKbe5ySbGnNriZlrHBNi2P8HQqFGzK5swjk
         BqPfQJPPykHD2mpkIZkVNaFyX3g8LH4hwwijkmdbeDynigS/AUTWWJNQ6/FQf756Zb2G
         KdxfYxyiWnCqP085P/zSSoEBa7nGkFs2A/kTfUoT2JidV5Q6KTqHDdQNu4ZtT6kU9Wha
         wH9pRt9dgfB/cTiejhwfpADrxOhfJN4kVs4OjiuVOrGdgtDVEII9TGiNBvMBIC3B4Vk9
         0pvsOs4H7LuFTBKa3/7lcyIuiY9SeDsmGuLUEiRlm7JNUpTxr5J/IbSDMTWttUxxXSer
         TM6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298300; x=1798903100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yzvpG1OTgpylyB+xWAPB3VJ8W/LT/Gojjf9SU529NRo=;
        b=ZfCifPg51VbyaxKzGia71Os7YPrYQ5H3oMuUWzvrIQVJfRHU4soR8VOFjAuJSO4MCl
         VPPLocSP/m1+3CCyA4IHg3h/vTgDhL6gx5SBWiOx77DR9wpGK+YmwdQZjXXcMsYl8GbT
         M5mAZCMtXVLkgnMBEBhwFeLkLZVlfGk9/ajn9kDrzuxhJEp/h4rCSzpMTuKEdb1st+/w
         N4ljCj5S7iexxqMQlk3F9xXrgklcde29UGcsXEXDq0EuFXsd829ppX2OUtD0Ujuir3c3
         cJRATtixHvCQorwk9dqZYA3qP19BceSxr3yfs6LZtG5zN/WzabjvXjyq9tsfmurWQtqo
         jgEQ==
X-Forwarded-Encrypted: i=1; AL+hErGcAzsfNBibWMTW2bE9x5GVU+EhP9R5MlDgL/tLI1nTm4FzE2rGCCCeqt9QxXcY4hzokWGqObr1nS0g9brpGkk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWGke9RKcIySE/lUppbSkM7unZkiaBfy9zHvHuN7+zNfF1JJNY
	wuRaM8RBb0IEdijRbOVkze60MsEDV41R8kgK/V2K8f+EJEF8rMV6LbzL
X-Gm-Gg: AZFdTZe6tjhnTqRSQ9tWqbqpMlpakhaImM7OOzvzNrWjh4dNmxD+KakAURUsbpZv4DB
	GCm1HSLMSzTwUkDNRqrKgQJY5+XkJR4gteoB5HnrUVQ1lASjdZiECav7w1XTwuyR+gi7ZdbIWFO
	0aBL3KOIGeB/XjE0JUA4HZQ1eKOS+33xSaRrHciQfgVtY0q7zro6ARXjSlue2mNwtCpzIS8yZ30
	8/wxc2N+E7To4/grOYIGSt0HHUh5IiNGiSMYvMa+PIlEORt6zVJOxhx0YxlFyuNgYiR8U5iJRgq
	61oq4uCwcyP1e7m6Qhme5S8zok4py5TCcXIjyV9JscfFbrIYenknyab8EL6J22r1gcST24WlDP5
	VeuSW5pnIf/ddeDnNWmQ3Lj1/FvHT/+lBFYbUwXAl2HOLmtTT4XHeZ4dPTD8Q2KN+Au6+N8Ehrp
	CpavTzgt3tjrUmvUul/431G68DuFt56MyNhERKcJw0K0XyQrFqPbOLlXhNctb4O8zsjLxeCcAAx
	n4XhQM3aL8LgEu954YRRX97smypADH9+zqvPRSuaMnf2FnbEky2KQoG6tgY3naJgXCS2/P4Qszm
	dHX3Az2E/Y10N3Qh5WjNXdcXCEwfh8xb2HIPVSNBQwdVZMnpOZnBluVUreAi+FAHvlOi22AtRej
	bRG9xr+MFdo778Fcqjm50gn9NE2/umt+31ZJu5Rd0Yp4LLDDujiFwHOcYdA==
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr256794565e9.13.1798298300643;
        Sat, 26 Dec 2026 07:18:20 -0800 (PST)
Received: from al ([2a00:23ee:16c0:366f:c8eb:bfe5:8c68:930c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm516908445e9.15.2026.12.26.07.18.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:18:20 -0800 (PST)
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
Subject: [PATCH bpf 1/2] bpf: Fix reference leak in the dmabuf iterator
Date: Sat, 26 Dec 2026 15:18:00 +0000
Message-ID: <20261226151801.371978-2-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226151801.371978-1-aaron.ilift@gmail.com>
References: <20261226151801.371978-1-aaron.ilift@gmail.com>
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

If a dmabuf iterator program returns 1 to retry the first buffer, or its
output for that buffer overflows the seq_file buffer, read() fails and user
space can try again. dmabuf_iter_seq_stop() has saved the buffer and its
reference in p->dmabuf, but *pos is still 0, so dmabuf_iter_seq_start()
ignores p->dmabuf and takes a new reference.

If a later read() stops before the end, the saved reference is overwritten
and the buffer is never freed. Otherwise the read() after the end resumes
from p->dmabuf and outputs all buffers again.

Advance *pos before dma_buf_iter_begin(), as cgroup_iter_seq_start() does.
If the list is empty, later reads now stay at the end too.

Loading the program needs CAP_BPF and CAP_PERFMON.

Fixes: 234483565dbb ("bpf: Fix truncated dmabuf iterator reads")
Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---

Please queue this for stable.

Tested on x86-64 in QEMU. With four buffers and 8-byte reads, each failed
read() of the first buffer left one more reference to that buffer. With the
fix, none are left, also with KASAN and lockdep. With the BPF CI config,
test_progs, test_maps, test_sockmap and test_verifier show no new failures.

Kang Chen's series for the open-coded dmabuf iterator [1] fixes a different
bug.

[1] https://lore.kernel.org/bpf/20261113035640.948458-1-k.chen@smail.nju.edu.cn/

 kernel/bpf/dmabuf_iter.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/dmabuf_iter.c b/kernel/bpf/dmabuf_iter.c
index cd500248abd9..d3c1733e0530 100644
--- a/kernel/bpf/dmabuf_iter.c
+++ b/kernel/bpf/dmabuf_iter.c
@@ -34,6 +34,7 @@ static void *dmabuf_iter_seq_start(struct seq_file *seq, loff_t *pos)
 		return dmabuf;
 	}
 
+	++*pos;
 	return dma_buf_iter_begin();
 }
 
-- 
2.53.0

