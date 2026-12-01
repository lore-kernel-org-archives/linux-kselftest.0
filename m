Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146428;
	b=htsbZ8G8iNyMH7thy7SoGe55cRLFVG+9c/vDi4HQ8/pUmV8oascsWz3JPbLeZZCG6G8t
	 Fkx/d0VCdCaeqDP5CYvX1/+ageu0srMWIGQL/7TRj2PQnqw5pIGlfLGKj8qlTGDxHg6AE
	 t1Mkx7oKFYQMwZle5KFF2kUnDHkwq/XPdVqu+veJ7yzFMQtBpbnPbqO0i+HLBpzmyRdIU
	 fezJqToSBWXjtsBLchtO9Ci+uqolLtYzEmKnMh9Vhy06w9yiyp77zbZTmkLTtZC03oIrH
	 yhqrz+JDd2qOHomSoMjdV6+ESWBEjlOYVdVpf4RP9t0Rrwl74Qs+Tmrgz3HP3YXIRcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=mwEAj4vimadmP7PqVR7e1/KGkFch7VkqjABSknI45J8=;
	b=cgsohtGn5QZ4Y2zBL6SZgtohZUZOEZ34OjJYUaIuBk54GAMSQwYuRkpsShmVs1eOyw6c
	 jjjh2huSJgoCsj8RVW4karsLDNPNm2K2TIyAtBbWPoz891F+YLwvyAIZ/rgb+ozjisvQZ
	 GwLpghlCugYAaHnuIbz/g3STppkRSw0WOK/I0psMEVTcAEGBz2e7gIbWgme5UVxcqYfFv
	 5eJl1VUu84+M50jus5IRFhGX/5Pf39KQTeVla+XRQQEux9LTxBo0ANgwzp6EGkYSV/yV6
	 d4Zp6830hHexbBtfoSx2TaO5CCR6aSaImswx7HUx65677OhpsvmTCAqvqN/OgAwSqMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--sidnayyar.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DkgyNftT;
	arc=none smtp.remote-ip=209.85.221.198
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707E4606A68D
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 17:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 707E4606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--sidnayyar.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DkgyNftT
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5eac41ff334so9182380e0c.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 09:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796146426; x=1796751226; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mwEAj4vimadmP7PqVR7e1/KGkFch7VkqjABSknI45J8=;
        b=DkgyNftTBGcaOFR4TXNn1T6vAKNzzi4/U+8uSMvwaziIXalP/vnrp5BP5BX5jVdF9y
         2yS5Ij/J4eLwO4i7aJnnLJEIufCCK4hWqXWtI92A8CzJ38Hmv1MItWoGIrZNNQSmKOOu
         KztMXVdKBnP00Ja7U2MukngKg4vcUhQDW+mxiavsFd8lhy2YuIdxNfgaiSPiFCoSn1eZ
         svN8RlI5/yXllgKJfnc205ArHT08KzUINZjYosS+u1OubXUInFJDsp33NkHuskRGOd5y
         W+n+9M5taKNwa8NoTbxvHmDd1b6fzUJmmfogWuVhRUnoWBSjf0ajTf7anf47aBBDuq27
         Nshg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146426; x=1796751226;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mwEAj4vimadmP7PqVR7e1/KGkFch7VkqjABSknI45J8=;
        b=PU4WGvDqsjkF1/LCewNdB0SkXq1wvJTZBeINERGHZSUdrHOLnSmRqg0mALY37eepxV
         7Xv0bZPajWPGHLtjZW2JjfWINpCPJmhj5cxeaIGw4i74Emmu8C58Aaa40DQcfJY5R6IV
         tEetbtmjil6Lp11tsl1oDqAQqBSkfF4It73ImOxSwfD7PSXCQigIkbpczFq8Pj9wGmma
         fH8YS0GMBl90BvEQVlUHXkicRvY9bTZB+rmZkSmW0YZ8nN7kZmwuRvLIKcEr4x7LVw1W
         lUzY2xGe31rsFiqVfacmERIHnj+COJGTjxWDyCc0MAd2j8P5O/e8mfGt/UWtUbVJ6QC2
         WbwA==
X-Forwarded-Encrypted: i=1; AL+hErFPQzGyLcSIuk421a9TzGhL496ZwzysQo2ynFSI6oGV2eXvMKfqzWcmtFW5NNBgQZRma0dVvpJVyCPXVrkj1Hk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8y9JkXegnvmV9vYRc2IYoMjoTJAxWF7gxBDFAMxOS/TimjDmHy
	VBdZrL/A6fgkRfL4CgzmfxqT7J8g9LR1C6Z74HGGL2jGCVRe4WH5VFNxbCSQlmUnWZq503BE1jU
	gqw714iQZHxrXv3EyxA==
X-Received: from qvcd14.prod.google.com ([2002:a05:6214:630e:b0:91f:3a14:b0ce])
 (user=sidnayyar job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6122:4690:b0:5ea:bda1:7689 with SMTP id 71dfb90a1353d-5ee8af0b00fmr26630553e0c.4.1796146426047;
 Tue, 01 Dec 2026 09:33:46 -0800 (PST)
Date: Tue, 01 Dec 2026 17:33:39 +0000
In-Reply-To: <20261201-lskel-struct-ops-v3-0-057f3d23ac0c@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201-lskel-struct-ops-v3-0-057f3d23ac0c@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-lskel-struct-ops-v3-3-057f3d23ac0c@google.com>
Subject: [PATCH bpf-next v3 3/4] bpftool: Generate attach and detach for
 struct_ops in light skeletons
From: Siddharth Nayyar <sidnayyar@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Quentin Monnet <qmo@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Anton Protopopov <a.s.protopopov@gmail.com>, 
	Giuliano Procida <gprocida@google.com>, Neill Kapron <nkapron@google.com>, 
	"=?utf-8?q?Thi=C3=A9baud_Weksteen?=" <tweek@google.com>, Maxime Ripard <mripard@kernel.org>, 
	Siddharth Nayyar <sidnayyar@google.com>
Content-Type: text/plain; charset="utf-8"

Update codegen_attach_detach() to iterate over BPF_MAP_TYPE_STRUCT_OPS
maps with BPF_F_LINK set. Generate dedicated per-map attach functions
calling skel_link_create(), chain them in skel__attach(), and close and
zero the corresponding link FDs in skel__detach().

Also skip gen_st_ops_shadow() when generating light skeletons so
skel->struct_ops is not emitted between skel->maps and skel->progs,
preserving the ctx layout expected by bpf_gen__finish().

Finally, reject struct_ops maps without BPF_F_LINK in light skeletons.
Because the loader program runs BPF_MAP_UPDATE_ELEM during skel__load(),
non-link struct_ops maps would register prematurely before
skel__attach() and leak in the kernel if a later load step fails.

Signed-off-by: Siddharth Nayyar <sidnayyar@google.com>
---
 tools/bpf/bpftool/gen.c | 72 ++++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 68 insertions(+), 4 deletions(-)

diff --git a/tools/bpf/bpftool/gen.c b/tools/bpf/bpftool/gen.c
index ee680f7c2116..da5f7c9d99ab 100644
--- a/tools/bpf/bpftool/gen.c
+++ b/tools/bpf/bpftool/gen.c
@@ -569,6 +569,8 @@ static void codegen_asserts(struct bpf_object *obj, const char *obj_name)
 static void codegen_attach_detach(struct bpf_object *obj, const char *obj_name)
 {
 	struct bpf_program *prog;
+	struct bpf_map *map;
+	char ident[256];
 
 	bpf_object__for_each_program(prog, obj) {
 		const char *tp_name;
@@ -608,6 +610,30 @@ static void codegen_attach_detach(struct bpf_object *obj, const char *obj_name)
 			", bpf_program__name(prog));
 	}
 
+	bpf_object__for_each_map(map, obj) {
+		if (!get_map_ident(map, ident, sizeof(ident)))
+			continue;
+		if (bpf_map__type(map) != BPF_MAP_TYPE_STRUCT_OPS)
+			continue;
+		if (!(bpf_map__map_flags(map) & BPF_F_LINK))
+			continue;
+
+		codegen("\
+			\n\
+			\n\
+			static inline int					    \n\
+			%1$s__%2$s__attach(struct %1$s *skel)			    \n\
+			{							    \n\
+				int map_fd = skel->maps.%2$s.map_fd;		    \n\
+				int fd = skel_link_create(map_fd, 0, BPF_STRUCT_OPS);\n\
+										    \n\
+				if (fd > 0)					    \n\
+					skel->links.%2$s_fd = fd;		    \n\
+				return fd;					    \n\
+			}							    \n\
+			", obj_name, ident);
+	}
+
 	codegen("\
 		\n\
 									    \n\
@@ -625,6 +651,20 @@ static void codegen_attach_detach(struct bpf_object *obj, const char *obj_name)
 			", obj_name, bpf_program__name(prog));
 	}
 
+	bpf_object__for_each_map(map, obj) {
+		if (!get_map_ident(map, ident, sizeof(ident)))
+			continue;
+		if (bpf_map__type(map) != BPF_MAP_TYPE_STRUCT_OPS)
+			continue;
+		if (!(bpf_map__map_flags(map) & BPF_F_LINK))
+			continue;
+
+		codegen("\
+			\n\
+				ret = ret < 0 ? ret : %1$s__%2$s__attach(skel);   \n\
+			", obj_name, ident);
+	}
+
 	codegen("\
 		\n\
 			return ret < 0 ? ret : 0;			    \n\
@@ -642,6 +682,21 @@ static void codegen_attach_detach(struct bpf_object *obj, const char *obj_name)
 			", bpf_program__name(prog));
 	}
 
+	bpf_object__for_each_map(map, obj) {
+		if (!get_map_ident(map, ident, sizeof(ident)))
+			continue;
+		if (bpf_map__type(map) != BPF_MAP_TYPE_STRUCT_OPS)
+			continue;
+		if (!(bpf_map__map_flags(map) & BPF_F_LINK))
+			continue;
+
+		codegen("\
+			\n\
+				skel_closenz(skel->links.%1$s_fd);	    \n\
+				skel->links.%1$s_fd = 0;		    \n\
+			", ident);
+	}
+
 	codegen("\
 		\n\
 		}							    \n\
@@ -1323,8 +1378,15 @@ static int do_skeleton(int argc, char **argv)
 			continue;
 		}
 
-		if (bpf_map__type(map) == BPF_MAP_TYPE_STRUCT_OPS)
+		if (bpf_map__type(map) == BPF_MAP_TYPE_STRUCT_OPS) {
+			if (use_loader && !(bpf_map__map_flags(map) & BPF_F_LINK)) {
+				p_err("struct_ops map '%s' requires BPF_F_LINK for light skeleton",
+				      bpf_map__name(map));
+				err = -ENOTSUP;
+				goto out;
+			}
 			attach_map_cnt++;
+		}
 
 		map_cnt++;
 	}
@@ -1385,9 +1447,11 @@ static int do_skeleton(int argc, char **argv)
 	}
 
 	btf = bpf_object__btf(obj);
-	err = gen_st_ops_shadow(obj_name, btf, obj);
-	if (err)
-		goto out;
+	if (!use_loader) {
+		err = gen_st_ops_shadow(obj_name, btf, obj);
+		if (err)
+			goto out;
+	}
 
 	if (prog_cnt) {
 		printf("\tstruct {\n");

-- 
2.56.1.839.g22a8290db9-goog

