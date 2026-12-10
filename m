Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880034;
	b=oFJkHGHHpdTrAA2NaYOh+UwhCTGMhLuEep2jMqAGCjlFzy0NVahnkdqeuAV57QTLv4sl
	 7Fr1VjF0VpJL9NusAv9P0/8QdTs10ocUfegIqK07UVA5rczyEuGaZtCQNKB03vuhisCH2
	 0wIu1Xy46RP33LvvOQYpFzSKytEsuYJyRqMPXSS33btqYtKj3BVTrpz2hEMJQWw30Z0zu
	 QHPyOAZu1vxSv/YW0YKYRsJEOismSAFyHk8HK0yfn1ZS+CS1gP0YKq/jXfBt8CiUlLOH5
	 BZP364z2tehh00hJ7+rVNKJJHIBIQ8U+F+6G28VUVif/NME56SSsrLohtaRKYfLYRPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dLA7zoPtXfcBEiCFPtpsjQ43lccsqOovko+xaBnN2Qk=;
	b=czNjlAj5h2COUroahMDi4pYdEKCDUnWgWu0RX8eAh358LhszYY6J84etwwlknPE3FVZK
	 AMTuar3d2EN+KKLvTXx85OLxMmgS2qcBUh4JKCWmrHm8EhrUeuAR6xj9b9uPsTH44jrpA
	 t0+2597y7ioSgNT8DhVd6AAi/uekNJ8yGhAbTO3nHcXJ2z0ecofpjbp80JYfeROATex/a
	 Rqy+/O0BnpmGVUjFUVgRLUTstseaNTuaTJy+j7Y+qR2PtTVpIppjRkqN8CIe6ZvDTCoQ+
	 QrRSrpkHSpq975e1Cq4Y3SEpEpxCBByywv20o2nljKUOtAfPPRtCaexxQg8Va0DLT4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Nt/H3OPQ";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF93C606A32E
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 05:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF93C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nt/H3OPQ
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1168599f8f.3
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 21:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880032; x=1797484832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dLA7zoPtXfcBEiCFPtpsjQ43lccsqOovko+xaBnN2Qk=;
        b=Nt/H3OPQ0c66ySiXdyJ1gXs55quOap12QyTPeA225XC/7wIAbNFsrC1kXTk/qleXGa
         TYka7s5Q7w6bf0m45emJ6fID2RIrrM9a3QacfInEk1BAMCS6jnyIaAAW1zGcF+7S5lle
         cB6f+DKHX8A1suJjs1Nkddgds7I5o137ox8oM4bVygpIdfcfSBv8z9hUB6gwIgOkZEo9
         XQmVq0fJGxb31DxUj27eezWA/2NVl5ntPSIQ1TPsCt/YPoptJQe/ktmi0h037lFTH/Qh
         f4r8oqega10Cp7Wmf7wBSsV4Ffo5drcwILw1vvmaUSriZDeREo9ZlrwPlg2Svtt2CbcE
         EJWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880032; x=1797484832;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dLA7zoPtXfcBEiCFPtpsjQ43lccsqOovko+xaBnN2Qk=;
        b=PzwA4u48hvhP1GCNPzCu7y8xBHEFiBQBCGKUBOeHxxcrS7NLu0VHw7mm4h/RSac+TR
         sP4rLTXgP0x83goKkTF7YYN0sFTYFu0VQl7BGeOB0hK2PtQyjKJPafwC/UKxQJIn4N/T
         s8O8F40gGsFx06phna1qJGQfSC4ff0EnMVt9qdMt9lnmDKtFIw0bUrB1ZffCEejBAncr
         mbK0L+Z43dXdLHDWtOFFKHiAn7Lg70Hq0WINlFKt+ZRyCYJvlI8IUCs+4UKTNuOMiiD0
         S4GD+44HjXQ/49mLB1AIJ8vLKpxdZJRfjZAuG2TiXR8SPuwbu7DnPQx9LXpxsdbGyWks
         9ZZw==
X-Forwarded-Encrypted: i=1; AL+hErHQaMbUg1bR5P/pZeU64md+/ldMvcu8rDW9p89ZXS8ABqwnKjRdZ4ACC6O/NzPDW3zUNFMvPUDHnXmAUbZMOIE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXSfjOb3qOLvsD7isKUBqpI/768PJ4bGrMwwCkodG1T/Vui3G1
	N+Bkvhx3zkGzZB4ZvAdaIx4KeYY7EtwN7dfvQlZdVTJnOCVcIrRiBCzy
X-Gm-Gg: AZFdTZclJZGdgomXaQjP3v2G4Q1tzKrqRY7UXoQAEUVIx5nKQeg6dD5CtygUxsBslhD
	GbkVvu+wOguHooeSwR/XQqNGUSTqgkWuNmuEUmNypSii2B+1QnARB+HeBtX6KjMPrjuzSltF/iR
	xZZQcnWBkSJ/K05cMv+i7iwc53MMlqhyMx/CUU6X4H3+kkusGYAm+94tLKG5bcM/qAAQUQjrc1h
	C/ZsYFdRtsvHfOqV134HJ4VRuCsmx+2xa5QrKQJ/BtQylmP/IwnY3UKmR3e1+4lAumFaQ5IpJ7p
	NKgEuM2zzvKHoAd72PGTQuGKDSI7rRnTjl2A4B/aDa1WSoR7Va1rkWzNHD87MyYSB4jv3anTll0
	zX6HzV2lpsZsd0S1l8mOtTnOVyHAlh+aKoYdd5oCE7WM3hdgFZKRtkTfLmeWjn2LE10+HWfUBFl
	JEx1MZuwe15z4ki3IohIrKRufdvwvlaoaiNmHrwYbqXDyEjmOotWPi8+Dion4yNBFg5oNQbnMjj
	yM/fFZ0PgpevgHDRuXdbE2xo+UQnr75UbO89zD9Yu3gKktmxRIRq5Re9d8D9ZEYwHgom3BAV9lB
	gK424O6EannT9gUXCwpNN+M26mm/UwUXRG26RibmEkwHeGQoVPhoGn4Y6qXIin53fJHB
X-Received: by 2002:adf:f146:0:b0:4a6:d298:832c with SMTP id ffacd0b85a97d-4e049d9f33bmr7188849f8f.31.1796880032168;
        Wed, 09 Dec 2026 21:20:32 -0800 (PST)
Received: from 164-37-236-41.. ([164.37.236.41])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm10562283f8f.56.2026.12.09.21.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:20:31 -0800 (PST)
From: =?UTF-8?q?Mehmet=20R=C4=B1fat=20=C3=96zkal?= <mehmetozkal12@gmail.com>
To: bpf@vger.kernel.org
Cc: andrii@kernel.org,
	eddyz87@gmail.com,
	ihor.solodrai@linux.dev,
	ast@kernel.org,
	daniel@iogearbox.net,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 2/4] libbpf: Don't divide by a zero alignment in btf_dump
Date: Thu, 10 Dec 2026 08:20:13 +0300
Message-ID: <20261210052021.119122-3-mehmetozkal12@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210052021.119122-1-mehmetozkal12@gmail.com>
References: <20261210052021.119122-1-mehmetozkal12@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btf_dump_emit_bit_padding() rounds the current offset up to the
alignment of the next member. The alignment comes from btf__align_of(),
which returns 0 on error: for an INT, ENUM or FLOAT of size 0, for a
struct that contains one, and for a kind it does not support. With such
a member after a gap, roundup(cur_off, next_align * 8) divides by zero,
and "bpftool btf dump file X format c" dies with SIGFPE.

Treat an alignment of 0 (or less) as 1, so the padding is still
emitted and the dump finishes.

The fix was written with the help of Claude Code, an AI coding
assistant, and reviewed and tested by the author.

Fixes: ea2ce1ba99aa ("libbpf: Fix BTF-to-C converter's padding logic")
Signed-off-by: Mehmet Rıfat Özkal <mehmetozkal12@gmail.com>
---
 tools/lib/bpf/btf_dump.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/lib/bpf/btf_dump.c b/tools/lib/bpf/btf_dump.c
index 3387ceb2a..e7fa111a0 100644
--- a/tools/lib/bpf/btf_dump.c
+++ b/tools/lib/bpf/btf_dump.c
@@ -931,6 +931,10 @@ static void btf_dump_emit_bit_padding(const struct btf_dump *d,
 	if (cur_off >= next_off)
 		return; /* no gap */
 
+	/* invalid BTF, e.g. an INT of size 0, gives no usable alignment */
+	if (next_align <= 0)
+		next_align = 1;
+
 	/* For filling out padding we want to take advantage of
 	 * natural alignment rules to minimize unnecessary explicit
 	 * padding. First, we find the largest type (among long, int,
-- 
2.43.0

