Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312766;
	b=XC6C9rt9ZyxJtOye0yFineimLDf2L3Zj9QBHIg0M0ZPu2uhrVt4u8od/TLHP1LbtgaNn
	 RTAtfBmOCXiaqnOFfmqGGuivUVNjy65wbGPxUlp2EQeTTtTsqzPt/WahttRkOYElJc2m5
	 PKn5iRPA8ZTjg3yTHo4S+TaR2R9qLlu36aqksIa4w5BrA4D2s4ZaWPrae7oQCOiTXWKzy
	 EFGAgTKdzc9hJhzYVOsIxtG7M6dSE9+2GRX2RxOOAh7hB2jThyXFWVhd39vaVb4WAa969
	 A8hhus2IlpMTN5Baa6HGuaDlXat5L19BUTEZGglbXqc0lzOV9XILCwBxcy00mtahocg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c6/JzYzedABD7LUMMMj8g0Q9qR2K/d5XYNAvqJ0OsLI=;
	b=tOzF09X8I+Sc6bEMLIFtZhAMtrhoShWj98mHYcWAKeRK/rwVWk0wff8z4/SDKwa50QDX
	 9sfPm26gd50W6D3miLqIqCryhO/ejyPERrE5CTGXP04iXRABPuRld+RMSWEghW7oo6ANf
	 eldRBMbT9YLiIRj9OiNHF0VJ4WKGo3hZLGBBPfP4jfiLgH2GPfZC+f2xBag0r8UMOqlmc
	 BVpMenVB8B06oWpnlpeerH/4Zk9inVrAgbS4ZS7RVxvil7hKbuB90NILu5hQ9QKRs+/qo
	 xPQvVtbaxyQ9on5P3Y1D4mYMJEZaF8DKr/dqkaS6wzT0WPsjJ7OkzcGnnf22n/0JqWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MhchhKlO;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60240606A331
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 19:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60240606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MhchhKlO
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso1829489f8f.1
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 11:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312765; x=1798917565; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c6/JzYzedABD7LUMMMj8g0Q9qR2K/d5XYNAvqJ0OsLI=;
        b=MhchhKlOj8sh+oPTipY9wvg5yjoNAlLgn/IbNSsafpywTm6C5yd/Wde1qrWiAhmbVp
         hUi91M8pAQdcWcX8elqpoUJAm9v/wEe9Rdq17vfH/aHeBXFWpI8/YnJeHxVsMpkTZo/B
         uE0xfQNvzeX/HYRm34Yn8i5ejPy9nf1GwMbUWhwIqGCORxNyjOjnl1eVK6YunMbSgrUe
         atnA4Vw3F03CKl6WlS2C5H8jVVv916Ka88uYkNRw5u7eCsg+4+++OhRDc17cw168C+Kh
         i/MfjXQ4yWtWJ+ZjcWiCWmEnyOWIgTN94C+EuKsVv4BOQ5sqPr3iaCKS0MgyLgjGZhPJ
         zEpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312765; x=1798917565;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c6/JzYzedABD7LUMMMj8g0Q9qR2K/d5XYNAvqJ0OsLI=;
        b=CD3j6TdxA0k+1ZPuT4KEkAkC50kmMZ2fVH7H3VTz2QUbjuDFDvGm9JaQ9iLscNXUZw
         bPSb7NCgXLJD9w26psdsLJd3OwPRZywIPk5AYUuUV3CdgmzVOS7dY5n8cN3O78QrTS43
         4+gVOxWGiyTmeqfJsqu4t6zkhsTg+cKLCO6huXcgdYwC9tYL2EdhR/b/NNFgiXkZPBRd
         lPij7ld3TCukPyloI9p5GSRi2jVaZmowwCKOk0kdix65Lx3OJlx3//PiulPZQFcPJo26
         6X6mrCZRxzy6xEcytONZVpYeXYVC0aAnE3WeRLBTCin8bJQMDLT6qQFHSWXcIMxsomzq
         0iLA==
X-Forwarded-Encrypted: i=1; AL+hErEiSD3dATOH9xhx1zWScwqzaxl0tDJRrYhipaG7TFW9IrwzAhl1Cb2j6LsEJF1/d0IMtk+vk5EmODs2dZcNuxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxLq2LPzW0z7WT4PRatA35BK8DnpGmNy3W6TpUs5avS0L+bZxp
	qz0QOFuznc/O4qFcwNgDPF2g0HaSjdP0+XdPHCD3xRABoNIgZt69TJVm
X-Gm-Gg: AZFdTZdybIRCpirvhOXZha86cLyxvmQjo86SopEo9GvcFfj89jWS7WjACKSNQ3P0fxp
	60YWgAPM5QgofS3Xld1elii1Rrv97o62XFpPKJTtvAlM8jlHNn5uIB5XAtr8Sk63cXNBcWEqkqW
	KYwfv/SOYRLJKlGfVFGdkJ0XqOaa3c3Np7RZ6pmD8A9m9mee/CprMaaQDo/W6RHWyC/ibGe6DqK
	S+eaNbNuwICtqNooW1Q/hSJuA1A4R6/bS5+w9HkWK8Sv0rgksRgkBay7qvNFCxoWlpjT6vlsfvr
	CmbfBP46tbmy+coLyvFzT/ydM5MKoW6zbP+lB39WIRb7YwFd6xrWrAmUKFBVwr4/ItNUtUy/boA
	lBT5Zo35slUOtjanrSM4k5BJTQShrzb9oE6YMKBPp6DqHKBXnIWOK9DCngQ1kRVPJfS1dmejM5z
	TK3ySXywwt68ChJ4807omRr9vfykN1SYQ+lUZa6zGSVQ8W1caCQn1QxQ0ySdZ95Y96dJIJeFJOf
	97jBAy7HE4hUJ3AGd3lsEgRkosyQgVku2tmnMgtp5vm/yavxb4vwIM3uFkbiaUpIa2Z9GVjaBQZ
	uUb7V6fqOdZB+swy7a5AG5hlmqf+pqqVLe/DvsJtIwdvj9fcykyGXfb1xH+nQjLyCYx7tx9dL4w
	GYPhqXiowneXmOA1LMWAdLlF+Y4EFhlufg5I=
X-Received: by 2002:a05:6000:1868:b0:4b7:7db4:2cd8 with SMTP id ffacd0b85a97d-4effe8b8ab0mr25955580f8f.35.1798312764647;
        Sat, 26 Dec 2026 11:19:24 -0800 (PST)
Received: from al ([2a00:23ee:21a0:712:7c93:4d67:a40c:a0df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm42087355f8f.6.2026.12.26.11.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:19:24 -0800 (PST)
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
Subject: [PATCH bpf v2 1/2] bpf: Fix reference leak in the dmabuf iterator
Date: Sat, 26 Dec 2026 19:19:05 +0000
Message-ID: <20261226191906.37326-2-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226191906.37326-1-aaron.ilift@gmail.com>
References: <20261226191906.37326-1-aaron.ilift@gmail.com>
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
Reviewed-by: T.J. Mercier <tjmercier@google.com>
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

