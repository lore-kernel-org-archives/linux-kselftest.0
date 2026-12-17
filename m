Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476636;
	b=LxR5XHuyY/PwWFsNtN2faUsTZ0SGxcQTpxp9lCru1NXvfT22ozApJGhbtWHdWb5ECN9z
	 IKBlFHgZDbdqQirZO5U9a2FeO6dkB4YXghrXhV2vAQFDAotv90RYIMy8zlBu3DpasmPLd
	 ukcNO7+eneAC1KCq/BcV/M5+Id2qyIgVVUd07yfGqWyiwsniyyITYDm26NYM6N/c2uuHi
	 om6/qlW6hUd9BDeePU2CipofzgQ2szqGqU9GmC+ZY4oU9sNrXp25fyo1nP/YDn76ZSXSc
	 hSF8YeNV/csHig6WmofVeF1MCD76Tg4uGRLP4dh5lEzF7+qn5Y/qCv/I+s234GSN1bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=aeOn5r+fzK0Hc2UdHu5SNvhw7RYWYK0s8a9BE4adguQ=;
	b=kw/BDdHCONfuQ73da4jriQ74CjGogfTs4/vYebnAy7zt0XWWq5r5hMsDfqQkNU8zbUUt
	 g3eVYLnSVkoQYvIXMqrSEsp0D6RZTsufbEyA54Bsw1GB/T7EWSRxaSGCzdPl74HQZB55L
	 NPGHMXaa+tO+d4BjZ5zej6JNJ//orfqLXpsAITUkMccfwfxr6p2EDYVSv8+laecF8t4wx
	 s5na8G5jH+y9KPgnaxyORbGrpJrEvEsl7q6xWO6iZnZriAsHKNbRj/ev+MxT2bp5z2ljA
	 UcvGzhPDG1u7HEzrS7KBCGDQU5PhfohHT+xv4teJaaRRTxpzv8aesr8YVXeu2xafU6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UnNUNMp+;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00048606A320
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 03:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00048606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UnNUNMp+
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f19b562441so133256e0c.2
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 19:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797476635; x=1798081435; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aeOn5r+fzK0Hc2UdHu5SNvhw7RYWYK0s8a9BE4adguQ=;
        b=UnNUNMp+zcDLfBCwc/CBtKQctnSZXlF2A1RdwgZsawFYKXRZFEqBUUw4cgCmlmrOLk
         GOrnKEhubsBbuhy1Z86JAEa8QwSfFyYNDOBnpVdTQB4RX/dpa4t5wts+EaCeMrQO4MP3
         Abe6Ky/SEQajBNfHNJItNTw3MfvALtFDTxg2eDP2mhFsqDSkVxSm85mSjF0YJR+3iCUl
         q8N+cgCUyt2yXpYPx4s68NH04saHln2LX96/azE46STMyN1TnmZ8Im1oplixQ+5B+/6W
         O0UgrIMQwZyPU8hq5VFHiKgNAoPLlbigbY5XPpRolMA3sNwME4B8DVD5uadsA97cWZ4G
         i+OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476635; x=1798081435;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aeOn5r+fzK0Hc2UdHu5SNvhw7RYWYK0s8a9BE4adguQ=;
        b=AQHznIobnklCUpzd+CmGk7LLIQx+FP9phAm/dlDS3FGqDQZC5OlImDluWW1Att4ALw
         afW7BARDvjmTux++rb2EyyNCd8tGaOtxrEsfoejGecYr7w8oIoaByQPk2RrgMbYSnTYp
         q/oAfkkWyhEkF32kNnK+R25hZ/+rFdYhd4gQ7II2KjCve1RuR6cTcWwk5+uhCChbXZut
         cYeb5sJL88CvnJvM1zPSJCuB1Jiog2EuJ6en4TMmMv9RdtGOobdYOXy0ywR0WVL+uk3r
         sOcTNCNnOJ1cTjXdLKboJuK+jcjczB3yEYiwBXbXnuYizAMVGIx6YWaj0i/DQ+qwW5T5
         y5Mw==
X-Forwarded-Encrypted: i=1; AL+hErGn43GAJeHH/rJrQQodSh/ASHm/TFYyeOlEVPSAC5qrDS9BG19TVIUCy4jliwVNjz0Nt7ejlh5V7BU8K6EgA8k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKWSbp7LZJHPjAqHKez66HejNojIXJeyqmeFaXeUDuyt5IfMe7
	wFv9NhV82z1Z9PIYIrMwRWGsnxKk6UU5x+gRESYTu/8OjNJIMKSh/86l
X-Gm-Gg: AZFdTZcnzznTNXdzEwAhXHbsv+wNuqC4SssaFpKFs2jFvWHIEkxOdN8HY3yeNfbNgbQ
	K3zF6/3NcmcAcTTI2nnM+F3y7/77tDN1DpF/ZXiGoMGQJzgqQXRDcUppJpbc0Jf20Ei6dkSbuqv
	oqMiGPhM5njZGwa1BS6UA5ejq4rmuxY2ohkJrC4XF5pBZh2jfnZHaudWGsyB37aDSSCX1xKzvjC
	XSzOgArbrgDLC+py+4qM0G7EZ51PddkdNdrj6HR5+kKohwQnM4g9c9TX9Zx5h3mbTg2LlmH7jIO
	3FO+v5j6ORokV7BO0MiQdFVGyE79WKCDmo+2o0BGvrWGs7JI8NFiOBVqlz/UtU1id4jnc/Ajcdk
	49slNhTh6ktblXEzZYaGOklr+pCL4ItWspouqmBWCUXUeHoamGjwxJ0XjCL+UzFDW2mLpii4rSn
	k+KgI1k4Stxe//ebSgvkm9lwZXwYzianMfj7UV/fOF3U9j0bimRRrsvIvvJVxA9kO6OU9DFn/D+
	+A+D4aDABYUUn762k8OyFfij4Ic0DRYzkdr/HFNPH4cuTCx8c3wgvxp7xp2/5M8Juf7DO+9ony3
	ZzYZF22lb5l26e1fj395tZ+0mxj+mHBZbOVk0iPa2bkRk+vKv+Bor5bdxqYMrCdg1R6AOM1VqhZ
	uMV+tH+twIL0uGQUG9fadiFvslu6cn1P7KK1XCiRs/Oek3k6ycM8nl1O7HABoDX4ZO8eplutLDw
	Rg
X-Received: by 2002:a05:6122:3a06:b0:5f0:5036:2fe3 with SMTP id 71dfb90a1353d-5f1bfaaea88mr157519e0c.1.1797476634519;
        Wed, 16 Dec 2026 19:03:54 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1ae88d0sm2027892e0c.4.2026.12.16.19.03.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:03:53 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 19:03:49 -0800
Message-Id: <DNMOABT0RT0X.1576OWVK4RBVG@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Quentin Monnet" <qmo@kernel.org>, "Shuah Khan"
 <shuah@kernel.org>, "Hui Su" <sh_def@163.com>, "Amery Hung"
 <ameryhung@gmail.com>, <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2 4/4] bpftool: Show struct_ops attached to a
 cgroup
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, <bpf@vger.kernel.org>
In-Reply-To: <20261217015817.189369-5-jiayuan.chen@linux.dev>
References: <20261217015817.189369-1-jiayuan.chen@linux.dev> <20261217015817.189369-5-jiayuan.chen@linux.dev>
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

On Wed, Dec 16, 2026 at 05:57 PM Jiayuan Chen <jiayuan.chen@linux.dev> wrote:
> +	map_fd = bpf_map_get_fd_by_id(id);
> +	if (map_fd < 0)
> +		return -1;

This hides a map that an LSM protects from writes:

  bpf_map_get_fd_by_id()
    bpf_get_file_flag(0)    O_RDWR
    bpf_map_new_fd()
      security_bpf_map()    denies FMODE_WRITE

"cgroup show" prints no row for it and exits with 0.
Use BPF_F_RDONLY, like "map show" does.

> +static void show_struct_ops(int cgroup_fd, int level)
> +{
> +	LIBBPF_OPTS(bpf_prog_query_opts, p);
> +	__u32 attach_flags[1024] = {0};
> +	__u32 map_ids[1024] = {0};
> +	int saved_errno = errno;

This repeats show_attached_bpf_progs() and show_effective_bpf_progs().
Like them, it prints nothing above 1024 ids.
Let's use those two. They pass type_id == 0 already.
Then no need for show_struct_ops(), saved_errno and the extra query in
cgroup_has_attached_progs().

The diff has all three changes and replaces this patch, except the doc.

diff --git a/tools/bpf/bpftool/cgroup.c b/tools/bpf/bpftool/cgroup.c
index fee1a26..8710eae 100644
--- a/tools/bpf/bpftool/cgroup.c
+++ b/tools/bpf/bpftool/cgroup.c
@@ -52,7 +52,8 @@ static const int cgroup_attach_types[] = {
 	BPF_CGROUP_SYSCTL,
 	BPF_CGROUP_GETSOCKOPT,
 	BPF_CGROUP_SETSOCKOPT,
-	BPF_LSM_CGROUP
+	BPF_LSM_CGROUP,
+	BPF_STRUCT_OPS,
 };
 
 #define HELP_SPEC_ATTACH_FLAGS						\
@@ -196,6 +197,51 @@ static void show_attach_flags_json(__u32 flags)
 	jsonw_end_array(json_wtr);
 }
 
+static int show_struct_ops_map(__u32 id, __u32 attach_flags, int level)
+{
+	const char *attach_type_str = libbpf_bpf_attach_type_str(BPF_STRUCT_OPS);
+	LIBBPF_OPTS(bpf_get_fd_by_id_opts, opts, .open_flags = BPF_F_RDONLY);
+	struct bpf_map_info info = {};
+	__u32 info_len = sizeof(info);
+	char attach_flags_str[64];
+	int map_fd;
+
+	map_fd = bpf_map_get_fd_by_id_opts(id, &opts);
+	if (map_fd < 0)
+		return -1;
+
+	if (bpf_map_get_info_by_fd(map_fd, &info, &info_len)) {
+		close(map_fd);
+		return -1;
+	}
+	close(map_fd);
+
+	if (json_output) {
+		jsonw_start_object(json_wtr);
+		jsonw_uint_field(json_wtr, "map_id", info.id);
+		jsonw_string_field(json_wtr, "attach_type", attach_type_str);
+		if (!(query_flags & BPF_F_QUERY_EFFECTIVE))
+			show_attach_flags_json(attach_flags);
+		jsonw_string_field(json_wtr, "name", info.name);
+		jsonw_string_field(json_wtr, "kernel_struct_ops",
+				   struct_ops_type_name(btf_vmlinux, &info));
+		jsonw_end_object(json_wtr);
+	} else {
+		printf("%s%-8u %-15s", level ? "    " : "", info.id,
+		       attach_type_str);
+		if (query_flags & BPF_F_QUERY_EFFECTIVE)
+			printf(" %-15s", info.name);
+		else
+			printf(" %-17s %-15s",
+			       format_attach_flags(attach_flags, attach_flags_str,
+						   sizeof(attach_flags_str)),
+			       info.name);
+		printf(" %-15s\n", struct_ops_type_name(btf_vmlinux, &info));
+	}
+
+	return 0;
+}
+
 static int show_bpf_prog(int id, enum bpf_attach_type attach_type,
 			 __u32 attach_flags, int level)
 {
@@ -207,6 +253,9 @@ static int show_bpf_prog(int id, enum bpf_attach_type attach_type,
 	__u32 info_len = sizeof(info);
 	int prog_fd;
 
+	if (attach_type == BPF_STRUCT_OPS)
+		return show_struct_ops_map(id, attach_flags, level);
+
 	prog_fd = bpf_prog_get_fd_by_id(id);
 	if (prog_fd < 0)
 		return -1;
@@ -292,7 +341,8 @@ static int cgroup_has_attached_progs(int cgroup_fd)
 	for (i = 0; i < ARRAY_SIZE(cgroup_attach_types); i++) {
 		int count = count_attached_bpf_progs(cgroup_fd, cgroup_attach_types[i]);
 
-		if (count < 0 && errno != EINVAL)
+		/* 7.4 returns ENOENT for BPF_STRUCT_OPS without a type_id */
+		if (count < 0 && errno != EINVAL && errno != ENOENT)
 			return -1;
 
 		if (count > 0) {
diff --git a/tools/bpf/bpftool/main.h b/tools/bpf/bpftool/main.h
index b1eb4b5..3198b6c 100644
--- a/tools/bpf/bpftool/main.h
+++ b/tools/bpf/bpftool/main.h
@@ -149,6 +149,8 @@ int cmd_select(const struct cmd *cmds, int argc, char **argv,
 #define MAX_PROG_FULL_NAME 128
 void get_prog_full_name(const struct bpf_prog_info *prog_info, int prog_fd,
 			char *name_buff, size_t buff_len);
+const char *struct_ops_type_name(const struct btf *kern_btf,
+				 const struct bpf_map_info *info);
 
 int get_fd_type(int fd);
 const char *get_fd_type_name(enum bpf_obj_type type);
diff --git a/tools/bpf/bpftool/struct_ops.c b/tools/bpf/bpftool/struct_ops.c
index 835e5e5..87ae6c2 100644
--- a/tools/bpf/bpftool/struct_ops.c
+++ b/tools/bpf/bpftool/struct_ops.c
@@ -38,23 +38,30 @@ static const struct btf *get_btf_vmlinux(void)
 	return btf_vmlinux;
 }
 
-static const char *get_kern_struct_ops_name(const struct bpf_map_info *info)
+const char *struct_ops_type_name(const struct btf *kern_btf,
+				 const struct bpf_map_info *info)
 {
-	const struct btf *kern_btf;
 	const struct btf_type *t;
 	const char *st_ops_name;
 
-	kern_btf = get_btf_vmlinux();
 	if (!kern_btf)
 		return "<btf_vmlinux_not_found>";
 
 	t = btf__type_by_id(kern_btf, info->btf_vmlinux_value_type_id);
+	if (!t) /* the type is in module BTF */
+		return "<unknown>";
+
 	st_ops_name = btf__name_by_offset(kern_btf, t->name_off);
 	st_ops_name += strlen(STRUCT_OPS_VALUE_PREFIX);
 
 	return st_ops_name;
 }
 
+static const char *get_kern_struct_ops_name(const struct bpf_map_info *info)
+{
+	return struct_ops_type_name(get_btf_vmlinux(), info);
+}
+
 static __s32 get_map_info_type_id(void)
 {
 	const struct btf *kern_btf;
@@ -372,6 +379,10 @@ static int __do_dump(int fd, const struct bpf_map_info *info, void *data,
 	 */
 	struct_ops_type = btf__type_by_id(kern_btf,
 					  info->btf_vmlinux_value_type_id);
+	if (!struct_ops_type) {
+		p_err("can't find the type of %s id %u", info->name, info->id);
+		return -1;
+	}
 	struct_ops_name = btf__name_by_offset(kern_btf,
 					      struct_ops_type->name_off);
 	value = calloc(1, info->value_size);
