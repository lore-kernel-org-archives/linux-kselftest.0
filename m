Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880033;
	b=AXzer0kDdkrYY2fM1qW2WbG4sTEzBsDmrjMcoF8LPyyjo7vjHNdEg2pf7VIywQGr8qm0
	 u4GIXM6sAs0llQoKTAwNfgDtM8VhtKN/IQektdiar77XeNMxXrMizRkSq4vF07b5n3FJL
	 m6INjnYsqX4V5kmO1lu6kA2n/crn6R4HPgFG3+5WamTMWtpR5l8NBAk9p6CL48pwW3Bg8
	 PGlYtYqV9KdH8owpXCpqQdhqNlcNcKiIG4jcSYgyc4K7C+e3e2uLthPYzdUm/76aPUaKF
	 8JcCmbJo3sbkECA+L/UimWwG6vQE6vQr9/lT4dv1lSkoNxKK7rG/NTw6ep4GNQVxAgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=St6z5/3iq7y+anuGj8Ts9tn3+Mfgz78AUYsAmrbxl5g=;
	b=CJSHnJlvIGZSCWGilwfcAWcFzE0i+JCY7Cn0Ya2EtdjwNRhoUBz1HqNxPb/ApQJMELfA
	 aFBwA33SspGgDxlCwRqxb096pDyU4ANv1tcQ3Z25oaZcya/W6LAU5/PFC52QkaiItBzN2
	 4VojOuxJ0YboXvxLYKnX57m6E6ieZ74iOjRkvtgVQwdZZIx73YDhVRsqoUZgpVjRC3iPq
	 oGgat1RqBHRCe0mPmCmdaBSo54s/usSep3nzV6gAp77955XxAukPkyzE/j4rxpH+CGG6+
	 JX8QHalAKbIBqO8vuLZIi/Ib76tmcXltti2KM9O3FZR75eWdiy9PNpaiLmGe55eX7bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVnOh8H1;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF1BE606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 05:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF1BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVnOh8H1
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a9be758734so1334950f8f.1
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 21:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880031; x=1797484831; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=St6z5/3iq7y+anuGj8Ts9tn3+Mfgz78AUYsAmrbxl5g=;
        b=ZVnOh8H1VNtC0nW2nlMgqdem44o7x67ISMUmNfO3DXYUaVDwQQJQWXrrTzeTjFuq6b
         zPXqOyvZ4Rr5rj2/BsUstK0roIIw7V4gUW97Kv0aNH2VfaxEtCfhOj+t7oxuNFaInbRN
         Eeb1gDyMyOPOoaDkNhDFsF1wz9n0wrTXexdfpvHwnE2zKNntSY6GMEUYM2X0oohkfvFI
         67MU9mif6WQcFoiNMYZBEvTupsnVQwFUlOoLqEekJqmEWnUqkOJFbgq2mCDYRu90yZkD
         DXL9vd3mV4NH96NwaJn5ayRoFP81cLnrKKgWvPhayS1RqAtCsmvhujsN0OvGMV8u1Dhw
         8EaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880031; x=1797484831;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=St6z5/3iq7y+anuGj8Ts9tn3+Mfgz78AUYsAmrbxl5g=;
        b=2wPpP1vjnV9sQcd1gXEpCdj+ZigON/4zgsU2zLOnlQa/5ZdbcrJ7AZed8jQcz1zLx1
         CWpt60WHLDUZBWrqHlL6to6X6FCE8t4CoRmOuyepIEcP36CVZt6Kn093ReFuqlNa7hvr
         aIt8pj3LUgrHye+RUFrhamPE+nvSl3kYlWOTrHtCuxw9zSAbQ/MZa0oxVbGx4AHStJMd
         uDAsRman5x4VzdW1EhtViIQr34xSJ0hdKmWWpOuPFjvBZpV1/xSjJc0jtilAR/lvPM58
         B8vZhMj5KjOkML2kA/6VKmpfAWn/aCsfGEVmaUZVo+dRJGNm3lz1dTalvCNdXrBFrain
         +vgw==
X-Forwarded-Encrypted: i=1; AL+hErE9Rc825imuQAYJ4d6SaKdnTHYOr9NjMaH3OFVWS9r0/f8+1dxKRaem9M6q/G+x5CIAY92j7eGfuG84LbvZkP0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBYWGkx3lacCCDEcKCU+vbmzeaKEPOCGbiSeyEM/cUyvdXADjB
	jXQuUuW9RWFnIoZRnfvZhwUZMQDya98173XtfOmRqE2LAAj4ZnvUEp+i
X-Gm-Gg: AZFdTZcudfDBKhhPbUuIcTrNrlfkE7cz/ZkYFuVJ1i7j6spXc/c/Rw3UVc0bXulR7hA
	kbj5RwZf0tbiAWq5OJH8STsCaky/ol1cvgWEqsIDlv2hMaH2WInEQd3kFx/zMef8G59vg0J45lo
	6MUN0+2DdYot8kBEIY+XOcQXcixhYdsJYP1A8ePfknhKVxUzOdaYD3gdQOjJAcAGV8xDtRM/C2O
	zkt3Xh/lhi8ywIXzUnsOkcqiG6CwSgiMs4R8sP3wksEz7Ohck3dztnYQN+wWu8USUEG8DQil1/9
	9DLffznFCy1UsSC4AngW57LLL8XiJqMKpwNQOBm3J/gE6126l1qauw/6aBrPQp0B+Npngx+eWpG
	t0UiRRrgtN8p38GGgWfBV/SeCCAaqXSGJBsObyS+8PMTcn6CJ4u2NntACEi2fJZge012hFux4Uu
	qgjY30NNmmrfLdthTBvInZ6loQUO0aaPIpHKoE9jK4BkaCFw5OVeLdEjsRrjYs1LEkLZzcOXPqj
	NEXdRXUqsSPdJ0Zkm+vk+QgyJxjdt0VHKZOVDvwJygTtemteXqNKbas7bkztlFkIQcxaujYScm6
	rxUuk0XbX3dUOeR56GKxqcb6+tMVdVg3l81o4Tv9IIbwQLB2sLhd8Bh0aOctDu/oaG9C
X-Received: by 2002:a05:6000:1789:b0:4a4:39bb:970d with SMTP id ffacd0b85a97d-4e040bf6df5mr8073438f8f.2.1796880030889;
        Wed, 09 Dec 2026 21:20:30 -0800 (PST)
Received: from 164-37-236-41.. ([164.37.236.41])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm10562283f8f.56.2026.12.09.21.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:20:29 -0800 (PST)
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
Subject: [PATCH bpf-next 1/4] libbpf: Validate the return type of FUNC_PROTO
Date: Thu, 10 Dec 2026 08:20:12 +0300
Message-ID: <20261210052021.119122-2-mehmetozkal12@gmail.com>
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

btf_validate_type() checks the type ID of every FUNC_PROTO parameter,
but not the return type in t->type. A FUNC_PROTO whose return type ID
is past the end of the BTF passes btf__parse(), and btf_dump then reads
out of bounds when it orders the types: "bpftool btf dump file X format
c" on such a file crashes in btf_dump_order_type().

Check the return type ID like the parameter type IDs. ID 0 (void) stays
valid.

The fix was written with the help of Claude Code, an AI coding
assistant, and reviewed and tested by the author.

Fixes: 3903802bb99a ("libbpf: Add basic BTF sanity validation")
Signed-off-by: Mehmet Rıfat Özkal <mehmetozkal12@gmail.com>
---
 tools/lib/bpf/btf.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
index a4bf01403..189d0496d 100644
--- a/tools/lib/bpf/btf.c
+++ b/tools/lib/bpf/btf.c
@@ -755,6 +755,9 @@ static int btf_validate_type(const struct btf *btf, const struct btf_type *t, __
 	case BTF_KIND_FUNC_PROTO: {
 		const struct btf_param *m = btf_params(t);
 
+		err = btf_validate_id(btf, t->type, id);
+		if (err)
+			return err;
 		n = btf_vlen(t);
 		for (i = 0; i < n; i++, m++) {
 			err = btf_validate_str(btf, m->name_off, "param name", id);
-- 
2.43.0

