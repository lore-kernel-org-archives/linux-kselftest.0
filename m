Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895020;
	b=0Q10zSmRR1Km94e2XjxI4WgHJH/gtnArhpHxGV1CEtUCGh96nxD2QvRLZofGEaHsuxb8
	 Y7MewEFEr7xw9WMxdxoLRtIlR8DDRUgX3sM0Rs+Bw2tZb6rg8LLHikMorXse+6bKAE+CL
	 9lTxDCcxUtat5tf2vZAxdaaYut8n/bvFeNAuplDzGbLieGMSXUs+2tCFBB4HE2cbI+Sg/
	 BMLeO7mipG4OKD0KF2sQpEkj+tuIhFdXcVOoXEW18mNuz6hoO5K+93T/39LVP/zWXNW/b
	 uK1xMjyK+xcRPpwHPQe0I9cKUBUMyZvjX5vxXrf3b/N8Anh4CwltgXtmwrYJqzUWm7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mF7LEmK8cbHbqrhFWh60GNl32xsBSrjQMXzRqnReRo8=;
	b=M1TZsuZzuYo5Q85Lt9tDrWJY/SAryeaCKpyCGStlyx9SZF4zLNWCP6Usf2ji/kwFNEWl
	 gqTBA9gqdNJAwL3W8Qimx3iDo2a6pAi3MqR5u2QJIzlOWTD9SXxERc53G/gAUixcHiEcE
	 IBiuzxDs2OaDWVT4lGcRWWQOHmYzSBlQ/y7eCGW+curd/L5b0WorzdzHsK8ukCQx2C9S3
	 9iRemvE59TgIAMH2aM+p21Fgzfe5KNfXegX+Rgk0v3KlNRVYBPCgH1eqaUNkQbc0bxfI/
	 ONJtjd1Gn49HYOmHXHeokRocUndQmogFcShTT/qrx6JNr2P6QEZjehaLmMwoxDNW3Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=duxvoq4M;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AD4606A683
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 23:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5AD4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=duxvoq4M
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce420ef6a49so359997a12.0
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 15:16:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895018; x=1798499818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mF7LEmK8cbHbqrhFWh60GNl32xsBSrjQMXzRqnReRo8=;
        b=duxvoq4Mlz1vBoy6yDbZEgsQ3LsYoxIICPtBevLwh4LSZQFlwV3U4m7buBs0s8NSzE
         MIOeiWPvRiR2L1bFfPAgaCGI++N8ZX1jDMZ4iR8hCTV4v49/oGQ4ZDrj/vy0x5EIQw94
         kP00m1U966wUquDgAZSPPFElXg9QFL/YfMAfPWM4TOmt3rOcawp7zRkr0MA/Qh9Vo+4k
         Pi9V1jPmbR0Lh8sX2cjzelSJK45sNO2PwJns9tl0cmXd+EZz8kG2fG5Eh9gjPvsSCzge
         CUrodVA92EiPwaIojJNOZE/Pwww4ka6FUDee+y0FU0xJoqFPL94/oWXbRmmgHF6uv/Fw
         CN+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895018; x=1798499818;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mF7LEmK8cbHbqrhFWh60GNl32xsBSrjQMXzRqnReRo8=;
        b=luuV+SL5yNb1X/tSO4D9mplyD9A6l2xKlsbJCQN2gPljrNCcvLLF30n/W4M6+53wbB
         YhJqJPwVdOfcOOTB9EUcLDUp6VmfSGer8C2xcNlViJLUqI2S8lshZ3UlSyU/z1IXgJSp
         +RqwtjMeidSbwWZj6a8K3CNTW/S4Ny+BNMlT4lO6S2H8HdgkhQBm+TwwPBJUeaHLVFGI
         jJN91Kt2APyQsxn/Epyut8PY2+jsNVTNj83UNLmjU7uV739T72Q81KK0pwL8UP4bvrNT
         HA6bvGJ0+U6iw/B8j+77JacMhzZ35IPuiHF2/nQSJh2zhh77YTGHaipM98luNXPnR+oH
         3mhA==
X-Forwarded-Encrypted: i=1; AL+hErF1rZHI3FPyAlu/s6DKaVbNz1VfGSOqzjq+cPm+c43+mNujxbY8QhrN+oqKXvP7Cr902cBUAoYaM3409GH6Abs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2YEVxJ8Hpo3OT1coIQ2BDvaXNOuNDQ80vNuvFptRES/f/aojm
	R7nWuEIbfp+w2C8KRXNqhXSNqiM51Rgy2/bVLJYzlFOa+vEsQCMBNwNB
X-Gm-Gg: AZFdTZfEcoX5cMLr3J/6KdIUK5oEVNQ27yhgyR7O7FYB0BLKEaLw5sQcIjhk0KT+oph
	e/aQUDRH7AVL4GNJo9BmDDCnkunOIB8vqAxvJZvu9U+YSlVUYow4NQGoVgoCOAqhR96AT7niywl
	KY1CtmTgqRFU+apqEnHrxeD/oXbErXEhDEwFB8jf+JyhF330nUNVnNIkUueaHBZXxvAqgQB2KcT
	48N/GWQzOqLa2VkdJsr2IufELo1ziJs6lM3VZOUxt590JUqvPaktlxgTTeLJ6xZMhY715cPHf9z
	cuDS8pq0NT8mrgBjlQ9oTL9mdsj6mQucwFrRbVoFD8ErSDYeiomPpK1jJXe+Vlr/teKu56cxqIT
	E+Ee3h/uHcTFuadzx4xws1y5PJYNycWCKsUPxysZPFQnNtHBAqH4tCltvihxbddilHK+5WA9vxB
	Z2io5fNseaAtE+oLS8oTm3qfH/EdRRIffsAbrv+aXNnjrotocwrp09saIQ5i9F/RzOOjJFSwLjk
	ZcoL1iBbwJWraC2XRzCxd5OrUIXT3Jsrh6MvV6wAijzeY2LZHAH9Vmt/gM6V0CeB0vdYTQ6r/9r
	Xjecp9cy3EVDzqM6VKptP0+W9JaZbXkgrzjkk0Mzzi4QPMWNFYFVtBjaLYjTjSETijrzqEiHdRj
	BjGV89FqGJ9QEHGip7qLiNjrY/UYsMxL1i6Ad7n2ooUplb/NPkVo+zKA4mw==
X-Received: by 2002:a05:6a20:488:b0:42d:6bba:ed3f with SMTP id adf61e73a8af0-4306ce7b367mr969093637.47.1797895018437;
        Mon, 21 Dec 2026 15:16:58 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm6872530a12.24.2026.12.21.15.16.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:16:58 -0800 (PST)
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
	sdf@fomichev.me,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next 1/6] bpf: Bound the index that bpf_loop() passes to its callback
Date: Mon, 21 Dec 2026 15:16:38 -0800
Message-ID: <20261221231643.4148390-2-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221231643.4148390-1-priya13swarn@gmail.com>
References: <20261221231643.4148390-1-priya13swarn@gmail.com>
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

bpf_loop(nr_loops, cb, ctx, 0) calls cb with index 0 .. nr_loops - 1, and
not at all when nr_loops > BPF_MAX_LOOPS. The verifier gives the index an
unknown value, so a callback that uses it to index an array is rejected:

  u8 table[64];
  static int cb(u64 i, u64 *sum)
  {
          *sum += table[i];                 r1 += r2 /* r1 = &table */
          return 0;                         w1 = *(u8 *)(r1 + 0)
  }
  ...
  bpf_loop(64, cb, &sum, 0);

The read of table[i] is rejected: i is unbounded.

Give the index the range [0, min(umax32(nr_loops), BPF_MAX_LOOPS) - 1].
The bound holds for every call, so it holds for the state the callback is
verified with, however the calls are joined.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7ab..9dac2c117d0 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -12968,11 +12968,23 @@ static int set_loop_callback_state(struct bpf_verifier_env *env,
 				   struct bpf_func_state *callee,
 				   int insn_idx)
 {
+	struct bpf_reg_state *index = &callee->regs[BPF_REG_1];
+	u32 max_loops;
+
 	/* bpf_loop(u32 nr_loops, void *callback_fn, void *callback_ctx,
 	 *	    u64 flags);
 	 * callback_fn(u64 index, void *callback_ctx);
+	 *
+	 * bpf_loop() passes index 0 .. nr_loops - 1, and makes no call
+	 * when nr_loops > BPF_MAX_LOOPS.
 	 */
-	callee->regs[BPF_REG_1].type = SCALAR_VALUE;
+	max_loops = min_t(u32, reg_u32_max(&caller->regs[BPF_REG_1]), BPF_MAX_LOOPS);
+	bpf_mark_reg_unknown(index);
+	if (max_loops) {
+		reg_set_urange64(index, 0, max_loops - 1);
+		reg_set_urange32(index, 0, max_loops - 1);
+		reg_bounds_sync(index);
+	}
 	callee->regs[BPF_REG_2] = caller->regs[BPF_REG_3];
 
 	callee->in_callback_fn = true;
-- 
2.53.0

