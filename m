Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548062;
	b=cxNGWWpuWnKF50NCqKGjkqMlYX0BpEls+ac8f5QPTaG5KKaR23tW9DU8hgIbgxdeLVjj
	 dBYdIzfI1Hg1YAgLDoxt08vMGfg3IzMOePz6QTbqU6PA1v9HkLkzzbjT3i+CoUVS+w1Uu
	 3Pqd64fg5UghCWChhCqquJEsu2fiejEJgcRxXeMA+Gyd80ST7x6HUV+MIHecohU7nDFVG
	 dFqq0ZRHoAGIQlI9m8hm02ss5bKR96gcp6BGizNdfqCG0fSta1CAWAn0cFXyBGNmGeM3q
	 bmRX8kYUUhTt9WP6j09xJ77htGo/C7zbboEQ/VRioodKTsoOvAuT+XfRXHZfxw9uwGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548062;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CXF+kpRhBiu1/3z4RK6yJnEMI80zpHRENHYqgNtX6/Q=;
	b=OR/7V8qZ+CjCvZIYCBGS+bXrHp+6TlKqrAFixluiTG6zOwePDboO+mCohicOXg8aKqKR
	 cwDdPiSodtn5XfaCU4bCigyeyOYWl4BKAi6OYQqOSebGgu4AMNBVmjdPadJwJDbE4pZUR
	 TMfS+/jQtOvUIjU92rfiDgyGzBbI9smmnZw8WLB+9NHSK2Hb/knW2tE0tWaWGT62E4vyK
	 ykR5JhQK5AgGe7qiIjdNOnQYpJowa/hNt3DRKKXeqs/LLNc532j4BqwIHpYitXHN6+Yg5
	 fisKDgqLYsKSR/oqZXtxV8THP79HEjBjmNe8W8KKYwKUkIcc+wUWChK87oG/UkeOIjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pGgRA2ds;
	arc=none smtp.remote-ip=95.215.58.86
Received: from mta1.migadu.com (out-86.mta1.migadu.com [95.215.58.86])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB334606A323
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 22:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB334606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pGgRA2ds
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=J7V64SFhmVdO1Qx9Kk683RboHpNEy0fI1dE9UuS1ag4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797548059; v=1; x=1798152859;
 b=pGgRA2dsUaDsRbiUilKW7Cl1uJFSNdnHNz0AAg2W5dlpT++mKUj9qGk2z7stESnc4OPuQsif
 LmdzfOqjhLk5G55SUjM92cVU6HK3ugTF1b2K3tQamzbaR1mIntgxMUWfNd3VphQtJCpL40i4YFR
 PCP1Q1pv2zrHeNZkGyQ5Kky0=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e1503bea41210b49;
	Thu, 17 Dec 2026 22:54:17 +0000
X-Mizu-Trace-ID: e1503bea41210b49
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: bpf@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Quentin Monnet <qmo@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Hui Su <sh_def@163.com>,
	Amery Hung <ameryhung@gmail.com>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v3 4/4] bpftool: Show struct_ops attached to a cgroup
Date: Fri, 18 Dec 2026 06:51:04 +0800
Message-ID: <20261217225220.14115-5-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217225220.14115-1-jiayuan.chen@linux.dev>
References: <20261217225220.14115-1-jiayuan.chen@linux.dev>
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

"bpftool cgroup show" and "bpftool cgroup tree" only walk a fixed list
of prog attach types, so a struct_ops map attached to a cgroup (e.g.
bpf_tcp_ops) never shows up. A cgroup with nothing but struct_ops
attached prints nothing at all.

Add BPF_STRUCT_OPS to that list. The query has no type_id, so it returns
the maps of all struct_ops types. They are printed with the same columns
as progs: the ID is the map id, the attach type is struct_ops, the name
is the map name and the struct_ops type comes last. In JSON the key is
"map_id" instead of "id", since it is not a prog id.

7.4 returns ENOENT for a query without type_id, so ignore it like
EINVAL.

The type name helper is shared with struct_ops.c. btf__type_by_id()
returns NULL for a type in module BTF, so check it there.

Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 .../bpftool/Documentation/bpftool-cgroup.rst  |  4 ++
 tools/bpf/bpftool/cgroup.c                    | 54 ++++++++++++++++++-
 tools/bpf/bpftool/main.h                      |  2 +
 tools/bpf/bpftool/struct_ops.c                | 17 ++++--
 4 files changed, 72 insertions(+), 5 deletions(-)

diff --git a/tools/bpf/bpftool/Documentation/bpftool-cgroup.rst b/tools/bpf/bpftool/Documentation/bpftool-cgroup.rst
index d1b8193dc576b..aaf4897315fa3 100644
--- a/tools/bpf/bpftool/Documentation/bpftool-cgroup.rst
+++ b/tools/bpf/bpftool/Documentation/bpftool-cgroup.rst
@@ -55,6 +55,10 @@ bpftool cgroup { show | list } *CGROUP* [effective]
     Output will start with program ID followed by attach type, attach flags and
     program name.
 
+    struct_ops maps attached to the cgroup are listed as well, with attach
+    type **struct_ops**. For those, the ID is the map ID, the name is the map
+    name, and the struct_ops type comes last.
+
     If **effective** is specified retrieve effective programs that will execute
     for events within a cgroup. This includes inherited along with attached
     ones.
diff --git a/tools/bpf/bpftool/cgroup.c b/tools/bpf/bpftool/cgroup.c
index fee1a260f6d1a..8710eae9a3d9b 100644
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
index b1eb4b5d991b8..3198b6c51417b 100644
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
index 05b6d1f85d343..974c15d50789e 100644
--- a/tools/bpf/bpftool/struct_ops.c
+++ b/tools/bpf/bpftool/struct_ops.c
@@ -48,23 +48,30 @@ static const struct btf *get_btf_vmlinux(void)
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
@@ -464,6 +471,10 @@ static int __do_dump(int fd, const struct bpf_map_info *info, void *data,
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
-- 
2.43.0

