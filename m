Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795545;
	b=ctfv0njjd+CC5kWj/LIQar0pdxHyiV8SzaVMtalskMqJvAtTVNYrBTikZdYSEdgC2mDn
	 Wnt6mr0yfgBV3BXqTFgrx4LTqUDkzfjhrcZwo8lZvnHnhhWMeCqXwXLCLxSNYYNI2dF2L
	 CfqfzC0v0LsUrI42GS/K/nYvNqKLSYXtHtFOl2N+fgLvbFY+xe/xSTIRJNSWN6SEXG0Bp
	 V4mpGwC/t3otLBFNg8mPInvl9PeyHXOqAdOLSHYG2OSDWOI5BUeuIfme0bNnL5+3+Fiu+
	 UY7ZX6fqzfW9ZIYm8G3JHJgwIQjTUSeEOIWo/D04AAOVg7o6k9uPwfAy/Llat4tXUEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q4GSrTaOX3A6kIAYQTCEERa+ZPKWhPfbQW38SuxJjYo=;
	b=DpFBfVk+jdERzSd1XbBIRK5qqu+ZRo/Vg+zIBqECuPbcpkGD2xnFmx8SkeeK0+C+cqqb
	 7EehqazJgZFtQDS1mavK8z43nVTfG0vUGVFVkqZEfZwTOLQjnk1nckfI+h70NXz9U2kUT
	 LMxfocPwn34L+FTMkQN4qnxPeT1Axbi8i/42TFn/75ljrARFN7S885sIkbFq57hrV8oVL
	 /lSmiTxgVD4OpqQBJFkGJKdkC7D5ATYFubc+wF++JRLfoETHsD5/khsFe3cs3V3uRFab8
	 xwfVgVXQ9S6Bi+N/QEy8vdQuAyrZYJTjknK0wJD0q5y1T4WhCkAd/Tl4+cPg3cIycvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PaiAc9ws;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8785606A333
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 19:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8785606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PaiAc9ws
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so1637776a12.1
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 11:39:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795544; x=1798400344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q4GSrTaOX3A6kIAYQTCEERa+ZPKWhPfbQW38SuxJjYo=;
        b=PaiAc9wsok0dRqNdSjcRMeEe/NM/oO3y1uN2bmuE/YsaoTd7qMIB/UdvGHXs5sDb3t
         2w6pFyLieDB5oHoWRw/3OPFulg4Mi5Lh1IKh6yqWWKyPF0dHCW510D/nilvjYkhxTKtg
         Yp0norjVKcxwR5/TU6m8PiZFzugBVOW0pLwPjupHl27B0EtS/5ukJejndGNS2dSU1Omz
         ghs71tLdP27WswVAm6nmJU1bOFMC10pIfldBpnT5i4f4loE9ozK6SONaljbXdqeqnh4L
         lx4klGb0TrcjXONK9o83HNJ5JZOoRga3LDAjtHlbPBEYw0x4gdlBOKR5VlmXwbrEN8ji
         skDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795544; x=1798400344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q4GSrTaOX3A6kIAYQTCEERa+ZPKWhPfbQW38SuxJjYo=;
        b=DFJdDfCd2n/N360Ri9dgAHqqijcm/RM08vnq8XpXz3ToyP65IC36bkMPcaH2VmFzBg
         BS+Qapr1D2fuHLYEITg7CqqCBti1XPia1Cb1bdMkihbqS8iv3YkwxNoS92PJ5k9YvRSH
         HOfHNHVKSTVb+hLtypnkwRS0QvNxbJGKToaZeAX4DeaiyKlzFytU+nfeYuOTBZNqbkRU
         TZOaBwFRIJmiKNg4AVetSstb6/9zEIRFtkPwrjtLhnNDhdNxikjuA9owa6u8d7KuomdW
         7wwLCZ8cupsIVW9YRTNX5AK9OFbH4SOH+6QYpkMEswd5Ah/39miBd2sNsNHMmv1ZWiKN
         o+uQ==
X-Forwarded-Encrypted: i=1; AL+hErFB4KIp8yUrI30R4T0VQACoHzN+hxq47oTZLW0yB9pFaCR5Q7UNQczphhz/KStGTgmVgSXVjRsYVmQkZqgdnHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/8VMbMcav9FkSfpfudnQ5+xf6Pbf4645ev+zdKDtE0Q0ZIRA4
	LvLNiX5bpJYU0Q4Rh2Y72y155notngwEN5KtN1X1NJsKeNuC+N+XjMQp
X-Gm-Gg: AZFdTZeejo9ZWIj/1d0Bxef95QYt+F2m+Z6V7jZuV0N3az3U1mlpPSmqSWMzmD8gqts
	vLZIqm+R+wxbWKHYIAs+uCHuUTvkkeintLGMc9aGmg2VvXu1+tOqcN9jgRdOsOHHsncOwJenzM/
	M6VOIWCw6pIAioEZaESzgAJqGAc+sGarA+LZHdz6FTCDu/jm4LWNZeOx7hn7XNDOinTJg6qHMEB
	OGyNGgvWi9wZRc9yj8PVNWW8ityeV732tGTlqNZDPh5LRcooKpGZBQ+tN90G2WwYSAQd3LmNQ0A
	lLJ52jQR4YhGhQ4MDguoPtsK4xS0uPIhWMqWdjUlBKhcgaScjPs1BpqwFP9D61soQj2er1yrGCo
	aJ5rMhv22NDqnWil0v+CiRcPqL4EKRYtl9Pi611tU8RSyI5Q8OtrsEEGOeqwF5+ulBlEh3gaChU
	8ntzMzz9v4kHvmHi3a4Hx6XmmZ3/GW4CAK/J4PONxNkmSYlCnDZ4PMz49Io068dY6cT2j69Y3W2
	u27mWTxsYuTqp+tglSQ2n1LcIRnAj3K2ZAivx+TEUMrtHxZAcat2fJeVR85/0SDchiAsVQDY4jh
	jYWLeTcTkQq48wx1YfAcKg9oyy9NYrB1W4OM4U9oTP5wGIEaeD6ufAWDRi1YfIqtkiWjrQCGCqo
	307yXIZSjcYUNGyt6Nam4KBelRrFPv4Ho5mMn4xdjr9iHV27e5vO5lMTpXhI=
X-Received: by 2002:a17:90b:2d8e:b0:3b7:e592:979a with SMTP id 98e67ed59e1d1-3b9b38914famr3333176a91.8.1797795544006;
        Sun, 20 Dec 2026 11:39:04 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm7880637a91.6.2026.12.20.11.39.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:39:03 -0800 (PST)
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
Subject: [PATCH bpf-next v3 2/2] selftests/bpf: Test narrow reads from inside an 8-byte scalar spill
Date: Sun, 20 Dec 2026 11:38:45 -0800
Message-ID: <20261220193845.4016153-3-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220193845.4016153-1-priya13swarn@gmail.com>
References: <20261220193845.4016153-1-priya13swarn@gmail.com>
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

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 .../selftests/bpf/progs/verifier_spill_fill.c | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
index 5f185ba1a41..87bfd96cc63 100644
--- a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
+++ b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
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

