Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621167;
	b=hko7Wo4vaSwMWuU4QbYbN20UemTCYV3QvlWseg0SUbvdywPLKGaEBJ0/I/G8uEljpH4y
	 nU5KTiDu9Vmdq6re39XYV9bcUbC5WKLlb37IcjHeJvvQ2lfUz0d2OApOPkcyxc3KG63Se
	 vf89OptXUy4+b3sqqpm20AunskNlrg9EsSe/NBNGRGCShDgAZn87GA1E2Xv01dHxeKmeh
	 o+MGKU1Y31lSwId0NUQzSp/F/b29ATtyxmDulvHY3hPawqyD7i+zTnebAr32JL5FQ8x+G
	 Wf8SxRBqhFKOZbnWspVWJDz0vdnhNJZpneuDlMwJJDw4DiW8Ow5p8CSCYqRUd0u8Mqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=dJQJhtp64KB4u0AtKoyFDNwzB5rvWHGT3+EYp374nNg=;
	b=xHYIcF8hk860zWoKFuXwJY4ukjckAFFNN63hO48rYZb/6cSFjvRUdUyldrM8Os963/wp
	 TFo9dSZJ3gPvtbnXZo6kF0ViKhBkD+GS2HX6lrGhe0nyV/Tyij7kOO8F6E6FdMFegPz+y
	 q/43RbFLOXnmTVEJCbSu/EMae/AE7Q4qK1ezjs526t7AfnW2vED00DWC0Q8XjIEdhdiNA
	 YRTYj/ImJ7iG68fM8G5CPOvR/9Pp5lkXzpTqpgPAftyX56/MG5MXy6SxTsrzfkIfhmXn7
	 /iJoweQqBOZXutOgIsrz73Tq588j5yvP9tixO6aqcTxG48PZWtl1CO4nQtH5JEHF9cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MD0US5Ip;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11945606A31D
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 05:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11945606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MD0US5Ip
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f02f04a426so22683195ad.1
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 21:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621166; x=1797225966; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dJQJhtp64KB4u0AtKoyFDNwzB5rvWHGT3+EYp374nNg=;
        b=MD0US5Ip95RRUmzp3ZU4EBun27yawGez+p6Pcu+eGu3tWwGNEH4oD9KNDLBiQgZJ4o
         Gw/3G3q8+Y41hZFWS7vhy4cHAbV844XlO0NXlOAG7/Xh7yGqo55AemB+ywGt2P8kJn+o
         c+2KHsx0Mp6CLyxWVCfAb1rXgiGRJlT3hx5egNmRE/ZI4vjiAt6qx3ZhzzT/EGMOagmU
         m0UdjDVf6tYE9foTTfUGlfRYA5V1ojtSr2FufALAffnSaaaIr26KEe4+xlsEhirnoDWm
         t4Wy8vq7s6gK3k4ozqFpkqjWMuTYwyutyIWKkVy5aBJnredA2c2Tq3zridNI6ptdNakW
         u3WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621166; x=1797225966;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dJQJhtp64KB4u0AtKoyFDNwzB5rvWHGT3+EYp374nNg=;
        b=ImDWd0i3+BVBrwlIzPHHpEzVepB27BAl0zc+S0ununYk0u91cA8A0ubNxFGzRIX2js
         0icopihRiTD76T69IV1uo/6vXxWSttDDF1FcbMlAEhhUinOVNf8A78BA/ISguJD9PlGH
         N7f+Osl2OYGjQwoW/mtZui+6JdSPxk0BuDtMeBVP4TO/ff9S4JRoa1IyPWfOizbbnjMu
         1evn1ibGRDb2T7jJhP2iGwym8ilqDM17j3tBXkkw3+D7Z0s9XfbTRptWJlElXq6wH+sO
         06Yse7HJlX1+oKu0HjxOHRE2sgH732sl+GmwXPspyjKf5wjJKYJ0HSkiy+4Lk3cPzN5t
         SFFg==
X-Forwarded-Encrypted: i=1; AL+hErFXvk0XsPGT1XmfZEXIvFlyAVIb2UD0VrYLKMbmLg2Jk/odx8UIksWUHomktYD1WBAtvWQHCjujzovgHLIymv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+eehFkLxngqZWLjw2CccjOM4MenTN0rNwh59x8blO+ISmFy+I
	KG1vN87IgacVhX7k08N+QdcP8Eixza2tSQjGgf3VtA0U8ZV+dhISYI0R
X-Gm-Gg: AZFdTZe7H0K5dE+KECLlFmPPtDprZyXvVGL3S2HusLjLfw1WlQuTaUcTCIQ85qGtbNH
	3SX6wu5VOMkvwIrxCA7qsntqe3/U/G3HNcGmkZh4njxRg59EdtIo+L5+AkcOJv45gqzECRMkgS1
	qx7rf9eg38vhsBEcqLMzMDs/WH61V20KB+Lyn7HOct4vptTQNa+NE+Ce/38vBhx6q1kpTtSYQGO
	oi9aP5idqnX6tX6qynXSayohO8FqIal0JmaumeJPQla6SxPJbGEkP1lSgyVUAaIAtMC2/iJ5fZl
	hj/RqVGEJ2kNvt7hbsdnjvr2a9PXC5KUPEZu+DVlI1LBGaJE/SD4JNcLnKTBBiGUk8XIjLPc+DH
	9XRNDK6d2BZZKKSi2WKl+bS2E/jUr3wmNKFOnTMX4fHwzsdK1jHvfIsUGExS87BpT82WanGDYn0
	G0K4rWUkeJkRj4oBMVg3L+sdjZP4nxGmmiVBVCrDv3FTBZY7/5XStvuVWZJYy7SxWyQvW/foV7P
	E0wpAn7eANkvWpEMfu98hQdmhLb0C5Zl+S3MihqVgb/A1iWM7lm2VSyEr+cJibri51hCyLzLTkT
	7c7HehpcBqzpl7d2IbCtVFW+K+svPpW1kzxMou12iz727r79I8qTEbT0aELNFMz4x463CDef9u4
	4cuyav/IS6v3i1PeOMYiQUNVzTplHc/puJA==
X-Received: by 2002:a17:902:d50b:b0:2e4:b112:14d with SMTP id d9443c01a7336-2f1ba225b6cmr93334555ad.54.1796621165970;
        Sun, 06 Dec 2026 21:26:05 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c609sm42468695ad.34.2026.12.06.21.26.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 21:26:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 05:26:05 +0000
Message-Id: <DNE91T23H6MF.38J1IOZR57FV0@gmail.com>
Cc: "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Samuel Wu"
 <wusamuel@google.com>, "Shuah Khan" <shuah@kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next 2/3] libbpf: Load objects with weak typed ksyms
 on kernels without BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <gg@condado.dev>, =?utf-8?q?Geyslan_Greg=C3=B3rio_via_B4_Relay?=
 <devnull+gg.condado.dev@kernel.org>, <bpf@vger.kernel.org>
In-Reply-To: <20261205-libbpf-weak-typed-ksyms-no-vmlinux-btf-v1-2-77cc642f7d4b@condado.dev>
References: <20261205-libbpf-weak-typed-ksyms-no-vmlinux-btf-v1-0-77cc642f7d4b@condado.dev> <20261205-libbpf-weak-typed-ksyms-no-vmlinux-btf-v1-2-77cc642f7d4b@condado.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 05, 2026 at 01:28 PM Geyslan Gregório via B4 Relay <devnull+gg.condado.dev@kernel.org> wrote:
> Have obj_needs_vmlinux_btf() tell whether vmlinux BTF is required, or
> optional because weak typed ksyms are its only users. When it is
> optional and libbpf finds no usable kernel BTF, go on without it.
> bpf_object__resolve_externs() then skips the typed ksym lookup, and the
> ksyms stay unresolved.

No need for the enum.
bpf_object__resolve_externs() already rejects unresolved strong ksyms.
So the ksym lookup can load vmlinux BTF itself and ignore -ESRCH.

-ESRCH is also the error when the kernel has the kfuncs, but the process
doesn't see /sys/kernel/btf. So keep the pr_warn().

Reduce the selftest in patch 3 to bare minimum.
Use proper kernel style comments.

The diff on top of patch 1:

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 2b188e6..595a865 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -3740,7 +3740,6 @@ static bool obj_needs_vmlinux_btf(const struct bpf_object *obj)
 {
 	struct bpf_program *prog;
 	struct bpf_map *map;
-	int i;
 
 	/* CO-RE relocations need kernel BTF, only when btf_custom_path
 	 * is not specified
@@ -3748,15 +3747,6 @@ static bool obj_needs_vmlinux_btf(const struct bpf_object *obj)
 	if (obj->btf_ext && obj->btf_ext->core_relo_info.len && !obj->btf_custom_path)
 		return true;
 
-	/* Support for typed ksyms needs kernel BTF */
-	for (i = 0; i < obj->nr_extern; i++) {
-		const struct extern_desc *ext;
-
-		ext = &obj->externs[i];
-		if (ext->type == EXT_KSYM && ext->ksym.type_id)
-			return true;
-	}
-
 	bpf_object__for_each_program(prog, obj) {
 		if (prog->load_strategy == BPF_PROG_LOAD_STRATEGY_DISABLED)
 			continue;
@@ -9968,6 +9958,11 @@ static int bpf_object__resolve_ksyms_btf_id(struct bpf_object *obj)
 	struct extern_desc *ext;
 	int i, err;
 
+	/* no kernel BTF: typed ksyms stay unresolved, the caller rejects strong ones */
+	err = bpf_object__load_vmlinux_btf(obj, true);
+	if (err)
+		return err == -ESRCH ? 0 : err;
+
 	for (i = 0; i < obj->nr_extern; i++) {
 		ext = &obj->externs[i];
 		if (ext->type != EXT_KSYM || !ext->ksym.type_id)

pw-bot: cr
