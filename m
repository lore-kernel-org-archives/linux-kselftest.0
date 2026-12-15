Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330011;
	b=InUDVZkxvOO92fKVXg7Hniml/7fUUrijLwXIP228cNll6QJ41xvK3NZPDMUw72xK5DsH
	 3F6BNXSglyCeKlZ7P9WZEbMiLiCNuaVB87WFowyliUe8ooGxFVYlvzZIe4zY8RWrJR23r
	 zKD/Iaxs3QwJGIGSSArta4Y3WCaONgJJ2xvz4QYqjAyleaqUofs/L96fltKLVm9DL5B0X
	 MrQYUYs+XwoVBVtrFGm1W0ilg3myTEirxagQXNUvFRZ4+G3EvPpGXmSaQZJrUwm2zPh1S
	 ntwIhotd94H4xmIO/ArCStWCBYIieTgavWMTCCIiT7W4pMGm2Ln9IgbOmwV7o8uZRnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330011;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S+sfmn5bnz+c2xHcT0EW7gSVxQgz+kp8AEw3YpIHCjI=;
	b=y/X/BajFHV/CVNWYN6de5/CLoACS++NZYdZOapzZLlbFyXPzMdQXbtZqvdav2r8KwIRe
	 Hei9LMDIP5oBnlPV20s2EcQEOJVGy68K4kSJwm4dYMpYEiefQN6F0B6NVWIx9pG9wtAXa
	 byaflO4x3KKVDG6piwDK+VomfjSX6kgBxFwL+hDBqxz4QwhtMu6hIrkYhvMJcVL6FH+5k
	 2HlhsIrylnVPUIduvFnzasUFX0nX11bvukPPORiIddAZNXoUhHvmsWf6Gi9rCJR/YdCKl
	 gDh8pdo0AWFehp2A6lNTDSrPFunXvS0hf6JErH+Pj4hQdhZOerD1/IMzZezfHGsQOeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bDxfivjB;
	arc=none smtp.remote-ip=95.215.58.194
Received: from mta1.migadu.com (out-194.mta1.migadu.com [95.215.58.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E7A606A321
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 10:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9E7A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bDxfivjB
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GMqTvLZbio5AyJRA+b9QkeWiuCueaj+tt6cpL6Psv1c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797330008; v=1; x=1797934808;
 b=bDxfivjBtAUF4Qx/zZFD0G9s1/C7Bwu4onkss01leuUroP30CWSd2T6XC4TEvAKGtWezy7ho
 jyyNRaKeBQvNAbQ/hYVrOnFHSGo3IWFU0KkzvNTFxRL3aE/AUa1zrjO4o4JVJMFtszuzx/zqGdG
 pAfnBSCLzPxh1gjeIQKjilIg=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f70af2b100d9829d;
	Tue, 15 Dec 2026 10:20:05 +0000
X-Mizu-Trace-ID: f70af2b100d9829d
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
Subject: [PATCH bpf-next 1/4] bpftool: Show the cgroups a struct_ops is attached to
Date: Tue, 15 Dec 2026 18:18:07 +0800
Message-ID: <20261215101923.12874-2-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215101923.12874-1-jiayuan.chen@linux.dev>
References: <20261215101923.12874-1-jiayuan.chen@linux.dev>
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

"bpftool struct_ops show" lists the struct_ops maps but does not tell
where they are attached, so a map attached to a cgroup (e.g. bpf_tcp_ops)
looks the same as a global one, and there is no way to see which cgroup
it is on.

A struct_ops map is attached to a cgroup through a link, and the link
info has both the map id and the cgroup id. Walk the struct_ops links
once, and print the cgroup ids under each map.

Printing cgroup_id in "bpftool link show" would be simpler, but people
look at struct_ops, not links, to see what is running, so show it here.

Only the id is printed. Turning it into a path takes a lot more code,
and the id is the inode number of the cgroup directory, so find(1) can
do it.

  # bpftool struct_ops show
  6: cubic           tcp_congestion_ops
  26: tcp_ops1        bpf_tcp_ops
  	cgroup_id 2698
  27: tcp_ops2        bpf_tcp_ops
  	cgroup_id 2698

  # bpftool -j struct_ops show id 26
  [{"id":26,"name":"tcp_ops1","kernel_struct_ops":"bpf_tcp_ops","cgroup_ids":[2698]}]

  # find /sys/fs/cgroup -inum 2698
  /sys/fs/cgroup/demo

Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 .../Documentation/bpftool-struct_ops.rst      |  3 +-
 tools/bpf/bpftool/struct_ops.c                | 82 +++++++++++++++++++
 2 files changed, 84 insertions(+), 1 deletion(-)

diff --git a/tools/bpf/bpftool/Documentation/bpftool-struct_ops.rst b/tools/bpf/bpftool/Documentation/bpftool-struct_ops.rst
index e871b9539ac75..bc7c19da863ac 100644
--- a/tools/bpf/bpftool/Documentation/bpftool-struct_ops.rst
+++ b/tools/bpf/bpftool/Documentation/bpftool-struct_ops.rst
@@ -43,7 +43,8 @@ bpftool struct_ops { show | list } [*STRUCT_OPS_MAP*]
     system.
 
     Output will start with struct_ops map ID, followed by its map name and its
-    struct_ops's kernel type.
+    struct_ops's kernel type. If the struct_ops is attached to cgroups, their
+    IDs are listed as well.
 
 bpftool struct_ops dump [*STRUCT_OPS_MAP*]
     Dump details information about the struct_ops in the system. If
diff --git a/tools/bpf/bpftool/struct_ops.c b/tools/bpf/bpftool/struct_ops.c
index 835e5e561f7fc..a6f45f90c4485 100644
--- a/tools/bpf/bpftool/struct_ops.c
+++ b/tools/bpf/bpftool/struct_ops.c
@@ -3,6 +3,8 @@
 
 #include <errno.h>
 #include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
 #include <unistd.h>
 
 #include <linux/err.h>
@@ -16,6 +18,14 @@
 
 #define STRUCT_OPS_VALUE_PREFIX "bpf_struct_ops_"
 
+struct cgroup_attach {
+	__u64 cgroup_id;
+	__u32 map_id;
+};
+
+static struct cgroup_attach *cgroup_attachs;
+static unsigned int nr_cgroup_attachs;
+
 static const struct btf_type *map_info_type;
 static __u32 map_info_alloc_len;
 static struct btf *btf_vmlinux;
@@ -316,6 +326,70 @@ static struct res do_work_on_struct_ops(const char *search_type,
 	return do_search(search_term, func, data, wtr);
 }
 
+/* A struct_ops map does not know the cgroups it is attached to, its links
+ * do. Collect them from all struct_ops links.
+ */
+static void build_cgroup_attach_table(void)
+{
+	struct cgroup_attach *tmp;
+	struct bpf_link_info info;
+	__u32 len, id = 0;
+	int fd, err;
+
+	while (!bpf_link_get_next_id(id, &id)) {
+		fd = bpf_link_get_fd_by_id(id);
+		if (fd < 0)
+			continue;
+
+		memset(&info, 0, sizeof(info));
+		len = sizeof(info);
+		err = bpf_link_get_info_by_fd(fd, &info, &len);
+		close(fd);
+		if (err || info.type != BPF_LINK_TYPE_STRUCT_OPS ||
+		    !info.struct_ops.cgroup_id)
+			continue;
+
+		tmp = realloc(cgroup_attachs,
+			      (nr_cgroup_attachs + 1) * sizeof(*tmp));
+		if (!tmp) {
+			p_err("mem alloc failed");
+			break;
+		}
+
+		cgroup_attachs = tmp;
+		cgroup_attachs[nr_cgroup_attachs].cgroup_id = info.struct_ops.cgroup_id;
+		cgroup_attachs[nr_cgroup_attachs].map_id = info.struct_ops.map_id;
+		nr_cgroup_attachs++;
+	}
+}
+
+static void show_cgroups(__u32 map_id, struct json_writer *wtr)
+{
+	bool first = true;
+	unsigned int i;
+
+	for (i = 0; i < nr_cgroup_attachs; i++) {
+		if (cgroup_attachs[i].map_id != map_id)
+			continue;
+
+		if (!wtr) {
+			printf("\tcgroup_id %llu\n",
+			       (unsigned long long)cgroup_attachs[i].cgroup_id);
+			continue;
+		}
+
+		if (first) {
+			jsonw_name(wtr, "cgroup_ids");
+			jsonw_start_array(wtr);
+			first = false;
+		}
+		jsonw_lluint(wtr, cgroup_attachs[i].cgroup_id);
+	}
+
+	if (!first)
+		jsonw_end_array(wtr);
+}
+
 static int __do_show(int fd, const struct bpf_map_info *info, void *data,
 		     struct json_writer *wtr)
 {
@@ -325,10 +399,12 @@ static int __do_show(int fd, const struct bpf_map_info *info, void *data,
 		jsonw_string_field(wtr, "name", info->name);
 		jsonw_string_field(wtr, "kernel_struct_ops",
 				   get_kern_struct_ops_name(info));
+		show_cgroups(info->id, wtr);
 		jsonw_end_object(wtr);
 	} else {
 		printf("%u: %-15s %-32s\n", info->id, info->name,
 		       get_kern_struct_ops_name(info));
+		show_cgroups(info->id, NULL);
 	}
 
 	return 0;
@@ -347,9 +423,15 @@ static int do_show(int argc, char **argv)
 		search_term = GET_ARG();
 	}
 
+	build_cgroup_attach_table();
+
 	res = do_work_on_struct_ops(search_type, search_term, __do_show,
 				    NULL, json_wtr);
 
+	free(cgroup_attachs);
+	cgroup_attachs = NULL;
+	nr_cgroup_attachs = 0;
+
 	return cmd_retval(&res, !!search_term);
 }
 
-- 
2.43.0

