Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754425;
	b=wUNkdn0KoxrUGL2fCo3KjVLbn1Lcv5Xy2sAmLVvlfomFqR5UaFmELoMC2OJ0Rk1zYxWT
	 nsQvWb6zc9Nzjg+hP5rhmqXG+8Q4V2t/Imr3sMZ5uu/cflg627N8lHlx/5grfZ8YoSjNv
	 L9O8DL/UqLzDcGJoBoA8bBqn4h2VXqQ1g3hjV1/mU+hB6sIPbM+o1VjzlSjCS9G8rUlQp
	 ykrlE9MKeJ+eBDwa43lLdyxmBY6iddaQEMp+uMYGcWNvoM0sGMm7Rn09LPuJETM9OzWVu
	 YgKJjWt4VeYbtQKllUkdJT7Tau8VB1tgwNX4EjeEvrZzNhBGS29HiqqfHt8FupXDd5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dkvpn96lYzob2qsdciCRfMzDKvC6cPMOQWiMN/rX0s0=;
	b=KbbeJKu7Sxc+CL18YVcIjwGmkKIu826Nn4R0FoJygZdzH8kF4kB4ykP5u1uCNJ0QQzvm
	 /Q3EhMGouDkeuwvla1RwkyFP3srCfEjSX1I8hxg6TNqsU2uob8apZA5Y+xuv2rxwHxbS7
	 6z3Bw9PM43nGj/i1LgOfZ6gycmT7s+U32ZjPZwvEVlZ6GsyV4B6uI4tTjZsXLZBNyu0br
	 n48fqgYWzW0X55ttmL/F9yPbDI4oUGH5+J/B+o3M+7j7t0na7byY2dqtca4sI+qgb03dj
	 CTj1LzwVSx+S6kQAFknlPVGCAcP02y5agWnH/hTDamm9A0zGaTzirpGJaDrMeGCtd1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ptdqJF4F;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAFB4606A31A
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 08:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAFB4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ptdqJF4F
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f554371927so9267255ad.1
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 00:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797754424; x=1798359224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dkvpn96lYzob2qsdciCRfMzDKvC6cPMOQWiMN/rX0s0=;
        b=ptdqJF4F706bvOWbs6vJIVF4iNdebIHmeA1ZOhHN12szclAWnKUryg/FV5x4cbmIdA
         KNtyuuvlxjewqD0efAif5h4yx5brTLeJyKKzRHykOoBSECGVD5NwaNgmCRMN+N6FQK+x
         vLge3l3hG7HAYqXkG8shMBUo7+2WLg+PMGlvLPA9I7bRNvTPYcY9+nqBbRsvClsH5blm
         nSI6uHB0NYCQt4yA6tsSJKBZRbkbYoLVY+bTTnCFjtMwklxv8j56c3ZMX5hP4YfKJ3ZZ
         hdCLxaSrPFvvEh3+kpUXu33H40/4sEqrCBl4cYhYbF+zm69ECmx1TWuSgjpwv4/5bfjH
         INHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797754424; x=1798359224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dkvpn96lYzob2qsdciCRfMzDKvC6cPMOQWiMN/rX0s0=;
        b=mecE2E47z0GZYPUg/8So9L1lhGQAMh2SKUGOOZHByRBltK1SKL/uu0pukNDwXyP83y
         6+9FDRcDBYfngB/x2pJibdOcu1o4gr5uk9Ipejg4+OgykOpMkpRN/oPU3g/OhV2X/BiH
         V+EWyf3mLGAGdkQWycF3S22SJ1BhmViILDwFDsSCNijfstKSpvdFWih1n82y54+l7su8
         gIq+Op355wQSfhaPU/F5Niy8zw+PwePcz3U5H5+ppzFQ/03Wnyl/N7/54HKU5n9vt6/y
         LOauFsnWBx3h4M2jgzjGQEy9Oeqvw436Jyth54Q4GRBhbLForASQvabphzFBYcmdynk6
         BIig==
X-Forwarded-Encrypted: i=1; AL+hErHKsga0JMN5aArU88qjYcQDzxE6X+Peh97FNLQ2aW4AG4O1JpGUGpJd+hBWhnGdYILgcM3dRV3gro+HjdVle5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uErMMs1mPa+FgN3s2exk0Pb5toW/i15PHM9vDp7oJrie8yWbrJn
	s5ztjyIvvolliyXxaI8zvybqyF+uKUqN6SUa10yArsWi7RFENu6ezmTl
X-Gm-Gg: AZFdTZcQWZkzjJSg9662DRfIF+w13U1tipepwr9ecT+bqToKAqJYm/+jWzuILIa3FzU
	dePQk5YdzWGohWVZeL/G7imr2CRc35ui0U5LvoXE8w9XHZ2+IK7Dp+qowa7pPaUL3H4hCKQ5kPU
	7JX8V589Za4/C5OQ2ykda6IjKjBeCziFm8OKHOsMj2nA5ueyZBStwOkYLWcqRmvG4S1i+vjydWx
	xebjfLkqZ+U+SwUCBRTZUgW1AVwVpFR04ZwO/msIONJ8O0p0dOwzqW1Y1jRiH2Uq0NZdkjZ8m3c
	xkxFgyTbVVP1Myv0FSCRsI6fddw2no4WoZzKCmZgUmW+OLT6jAJga6IHHsyUWM2QtmztYSas3CG
	LCBmvnNmhYRhlgP6k9g97uc+sZcv6Kh9vVxrKfLtf9v7AhzpC38JRwMDUXvohju8ezwZmCl7/4F
	dl4xLmsfuDvycqKDAZeUwfD0Z06uU6dFVD5tAM1E30Icu4oZbAbfMwC5y0jFzPTWahA1FdeBi2F
	BQ1YL3nu2uuTpel4+LrPjphkjQMA3OC6I3KpKiaXlSE+bLo+QBdYs7Nd19FhGbJ9qL0/HxV3SlG
	FRzpvnJs+julRCbFC45+SdHEsp2TKW0/6Z2sQkv033Zm/b1A+GpAev8eS/FWLzpxViQu1mQqozr
	7FaHZSU72LvKxGm6IbYAO6PxlUji6Gr9gKHnFRhaldgWzo2jkFCUqBdvgQA==
X-Received: by 2002:a17:903:251:b0:2f1:8e40:72b6 with SMTP id d9443c01a7336-2f580891831mr30202455ad.16.1797754424284;
        Sun, 20 Dec 2026 00:13:44 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52d22fsm22057595ad.75.2026.12.20.00.13.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:13:43 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next v2 2/2] selftests/bpf: Test narrow reads from inside an 8-byte scalar spill
Date: Sun, 20 Dec 2026 00:12:15 -0800
Message-ID: <20261220081215.3950615-3-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220081215.3950615-1-priya13swarn@gmail.com>
References: <20261220081215.3950615-1-priya13swarn@gmail.com>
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

Three tests: the high u32 of a constant spill whose low half is dead
(the case of the bpf_loop() callback in the previous patch), and the
third byte of a spilled range, which is accepted when it bounds an offset
into a two-byte buffer and rejected when it does not.

imprecise_scalar_spill_half_dead reads the high half of a spill of r6.
With the previous patch that half of 100500 is known to be 0, and the
read would no longer go out of bounds on the second path. Spill 100500 in
both halves, so the test still checks the precision of the dead half.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 .../selftests/bpf/progs/verifier_spill_fill.c | 73 ++++++++++++++++++-
 1 file changed, 72 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
index 56a316d787a..87bfd96cc63 100644
--- a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
+++ b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
@@ -1432,7 +1432,7 @@ __naked void imprecise_scalar_spill_half_dead(void)
 	"goto 2f;"
 "1:"
 	/* causes out of bounds access on a second path. */
-	"r6 = 100500;"
+	"r6 = 0x1889400018894 ll;" /* 100500 in both halves */
 "2:"
 	/* Force a checkpoint before the spill. */
 	"goto +0;"
@@ -1512,6 +1512,77 @@ __naked void fill_32_bits_spill_16_bits_bad(void)
 }
 #endif
 
+/* struct { u32 off, len; } c = { 7, 1 }; c.off is dead after the jump */
+SEC("raw_tp")
+__success
+__naked void fill_2nd_u32_of_const(void)
+{
+	asm volatile (
+	"call %[bpf_ktime_get_ns];"
+	"r0 = 0x100000007 ll;"
+	"r0 = le64 r0;"
+	"*(u64 *)(r10 - 8) = r0;"
+	"goto +0;"
+	"r7 = *(u32 *)(r10 - 4);"
+	"r7 = le32 r7;"
+	/* r7 is an offset into two bytes */
+	"r1 = %[two_byte_buf] ll;"
+	"r1 += r7;"
+	"r0 = *(u8 *)(r1 + 0);"
+	"r0 = 0;"
+	"exit;"
+	:
+	: __imm(bpf_ktime_get_ns),
+	  __imm_addr(two_byte_buf)
+	: __clobber_all);
+}
+
+/* The third byte of a spill of 0 .. 0x1ffff is 0 or 1 */
+SEC("raw_tp")
+__success
+__naked void fill_3rd_byte_of_range(void)
+{
+	asm volatile (
+	"call %[bpf_ktime_get_ns];"
+	"r0 &= 0x1ffff;"
+	"r0 = le64 r0;"
+	"*(u64 *)(r10 - 8) = r0;"
+	"r7 = *(u8 *)(r10 - 6);"
+	/* r7 is an offset into two bytes */
+	"r1 = %[two_byte_buf] ll;"
+	"r1 += r7;"
+	"r0 = *(u8 *)(r1 + 0);"
+	"r0 = 0;"
+	"exit;"
+	:
+	: __imm(bpf_ktime_get_ns),
+	  __imm_addr(two_byte_buf)
+	: __clobber_all);
+}
+
+/* The third byte of a spill of 0 .. 0x2ffff can be 2 */
+SEC("raw_tp")
+__failure __msg("access may be outside object bounds")
+__naked void fill_3rd_byte_of_range_bad(void)
+{
+	asm volatile (
+	"call %[bpf_ktime_get_ns];"
+	"r0 &= 0x2ffff;"
+	"r0 = le64 r0;"
+	"*(u64 *)(r10 - 8) = r0;"
+	"r7 = *(u8 *)(r10 - 6);"
+	/* r7 is an offset into two bytes */
+	"r1 = %[two_byte_buf] ll;"
+	"r1 += r7;"
+	"r0 = *(u8 *)(r1 + 0);"
+	"r0 = 0;"
+	"exit;"
+	:
+	: __imm(bpf_ktime_get_ns),
+	  __imm_addr(two_byte_buf)
+	: __clobber_all);
+}
+
 /* check valid spill/fill, ptr to tp buffer */
 SEC("raw_tracepoint.w")
 __success
-- 
2.53.0

