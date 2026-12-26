Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798267270;
	b=R41r5DIv33Tv85OJprxzkPLJdFwznzo+gp85ZEDaCKM7pfO77gaAyhuCqFNawZ2ZuGH6
	 9gkj0Y+qGh6UbUwn7BoXDhA3wbJJZM20Mj0Qptd4qVrdIKcmaDa47yG8u80e0R/Ma1p6l
	 HfhxANcAR+rlp65HRj6lE2MIAy49I46OLGkUKFcapCiEz0/I3MuJYC9NV78XLpVsGm1rA
	 K5BZpsrI3FjfIR0tZRS49lD1ZzOZs9rQ/F4xLE696uBb9swBTAJGOP+662ImiUz9Ie7pr
	 PYb4B9FnxQF8/I0s2lMyymm551+CgQnp93XDl1iKentCyOUCjNc6mC78izSHtXl+msA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798267270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jMKTEo4/g9sER63xssJ9WUowv+dGWR+AWRcTFbSa0G8=;
	b=vfhrV3jx4+ejq9mpchqJDZFyzpzj7jP2rgQG9Xl9X8KzrNpCARKEpfy88l//M5eRTBPu
	 CLk1I4p2HV8Lz1TAw3XpXW4/j91h7Wuwa4dw+B3JtBDYPZU5Tbgc5uJHNPzjSeFg4Lm8K
	 grccoulBrTIrENDygwLzc7zAZyIFsMOvqLf5S++Hv34kHamg7I/aHu4XAXxqt73ARiJZW
	 oZ9F2+6PAXVXNtt5nb9a/vEuUOM0aapiMa42N/V440R25A7dJLQ/QzbYcQh4Ig7xyxwA9
	 BpwotaK36SoQcRYpHdhVjg4LvRPhA1n7xkkxGoxyGfem319z6Uyp23sOyzyIDRCkLiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFNUtM+t;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71EA8606A323
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 06:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71EA8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFNUtM+t
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f5a104417eso33407805ad.0
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 22:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798267270; x=1798872070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jMKTEo4/g9sER63xssJ9WUowv+dGWR+AWRcTFbSa0G8=;
        b=UFNUtM+twTTAYynOrCxukAwb1JeB36DHav6O6whHDhDN8TxH8XlUGYeFmZdfFfct97
         jppJg12HGu7wkrWqueUYk1AESd7sMUVk0eDwdWQ/zSLIdh2GvyuGaHLp/LlHdEYXtG0/
         L70ef3HcerGgADWaNjDf2FbcbsSajdD99EYeHg60a/1jSJ+8bu9kU21rGjGZaqx+82Jd
         dED4X/V70S6f2S1Y2M0prHSQnQtTM/QqMByhgcrLxG4D+gHTaUrWQzWbXRzUD7vPHAXK
         W2BwbCd1IiX5vjv6TH+p8SieTV8j+pMdQ0DMyiLwLmg+TbK9P0lUJOUPWiZpga22xu6w
         7/Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798267270; x=1798872070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jMKTEo4/g9sER63xssJ9WUowv+dGWR+AWRcTFbSa0G8=;
        b=GIzh5vJh8JxEVVN7giMxg5F1jpaxCRTwIBAzItfr/vAJeF3YveeT/pSQRaMk6SNGOx
         mCWtg9L+bJe2LvocClAFOxrcHmF5qRfB1d25NyxPEOMm2lqdTaTFxm06yLWESha4rpK+
         P56A8TVNXMIkv6VNxYu35xwl3YuAP1tbhU7Ik/Jh4KRhnQwJd7M06/1mW8MKuEuRRWE7
         Y/hm4+BY7W4YVTJllo+fQqDWaLhiqeZon717u3HgGfHQJC9f4fWm2ZKwoa/lxG5zcOi4
         O0ihMqtXq08jWL93nLglJYYraJNDF8epT7kzFYypMLCOTJ79eAmKMFS/MwqAOVirKqTI
         g/Iw==
X-Forwarded-Encrypted: i=1; AL+hErFf8i6L/9MC0o/k8agq8g6juy1NzJ48mZFdOHK89RqwCLTEzWuMEfKDCILYE9TQkTbDH1bEVP3gIMb8En1MGdI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGEN33D6S/vZyxPDHUu4axPTMLZT9DlmgZpSj4hZr5N6JPWu4f
	5J+f9ghN2ND/q/f+NBxazHhcW2YxaLq55WK/1xMt46Milj4HI51tfDmF
X-Gm-Gg: AZFdTZdjzMujPE/qaih4fVV7QU/lzOpGN2dlIn8NLmAEnsi/4bHa3PCObRSjGK6xG4x
	D7Wv4qw8sVstgc+0wO9BK0MxQ0BFpu/lSO4NRP20qJT/ixymLOO7I03XpgkWEGsq/j9HbgIhVPl
	2oP9tmIC51rGbc2NfEBJjUPMKKlCGHihNOlsSxQ9npZSYsEJ/M+TuMBmenqxtWWnK4IRI3Qy26I
	CEyx3ncl9cOXlu/g3Ywxv4m0SVpn5V/VC7r5DVd0MpJH/ls2wEFEvQGCNfr3afoefO2M+Uujm10
	EzEUdmiuR3TfGZ0EMy9Fr0gGRxZM4hMvFmjB8xr5vrchqrrQlI5qPVYb3RsOjui36uPo0DdTjl6
	IcxA34VbZUtFvhGttTj0jH2YQ7sos5hK/3SGqqIfGG+UWBCxe3AlTs9glysWcJGEe2ctgFAm+Ev
	S7SRH3LsUIxYwbtdrrwgPhcUr8WMeNieYSfM0heyIeIXK1rnRjeXE2s4PM2eaHMxHyDnb3yipkK
	p6n8kSR6zDkNSsBHkjDRGYO1PvwKrWoTTWcOS9P+cO8i6CGAHERpTOEpskP5BA+p6mvPEKWqasy
	spzpfE96bjtK58e3VleqtB2ZCc2LM8rqdwXjuQ+OusYHUUVc+sylvdoLhJZ/WESiv4AsOusiV2Q
	LDu04UyZ6/XHVON3GeaQj
X-Received: by 2002:a17:903:32c3:b0:2f5:a1c5:bdf5 with SMTP id d9443c01a7336-2f76549dc4fmr102820555ad.2.1798267269255;
        Fri, 25 Dec 2026 22:41:09 -0800 (PST)
Received: from zhenzhongw-System-Product-Name.tail07b66e.ts.net ([188.253.121.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b3cb9493sm40953315ad.27.2026.12.25.22.41.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:41:08 -0800 (PST)
From: Zhenzhong Wu <jt26wzz@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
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
	John Fastabend <john.fastabend@gmail.com>,
	Quentin Monnet <qmo@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-api@vger.kernel.org,
	Alejandro Colomar <alx@kernel.org>,
	linux-man@vger.kernel.org
Subject: [PATCH bpf-next 2/2] bpftool: Show the expected attach type in prog show
Date: Sat, 26 Dec 2026 14:38:47 +0800
Message-ID: <20261226063847.400359-3-jt26wzz@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226063847.400359-1-jt26wzz@gmail.com>
References: <20261226063847.400359-1-jt26wzz@gmail.com>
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

Include expected_attach_type in both plain and JSON output. Omit the
field when the attach type is unspecified or the field holds a
struct_ops member index.

Signed-off-by: Zhenzhong Wu <jt26wzz@gmail.com>
---
 tools/bpf/bpftool/prog.c | 43 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 39 insertions(+), 4 deletions(-)

diff --git a/tools/bpf/bpftool/prog.c b/tools/bpf/bpftool/prog.c
index 1d048f194ba0..eae005fc864f 100644
--- a/tools/bpf/bpftool/prog.c
+++ b/tools/bpf/bpftool/prog.c
@@ -443,7 +443,32 @@ static void print_prog_header_json(struct bpf_prog_info *info, int fd)
 		jsonw_uint_field(json_wtr, "recursion_misses", info->recursion_misses);
 }
 
-static void print_prog_json(struct bpf_prog_info *info, int fd, bool orphaned)
+static void show_expected_attach_type(const struct bpf_prog_info *info)
+{
+	__u32 type = info->expected_attach_type;
+	const char *name;
+
+	/* struct_ops stores a member index in expected_attach_type. */
+	if (info->type == BPF_PROG_TYPE_STRUCT_OPS)
+		return;
+	if (!type && info->type != BPF_PROG_TYPE_CGROUP_SKB)
+		return;
+
+	name = libbpf_bpf_attach_type_str(type);
+	if (json_output) {
+		if (name)
+			jsonw_string_field(json_wtr, "expected_attach_type", name);
+		else
+			jsonw_uint_field(json_wtr, "expected_attach_type", type);
+	} else if (name) {
+		printf("\n\texpected_attach_type %s", name);
+	} else {
+		printf("\n\texpected_attach_type %u", type);
+	}
+}
+
+static void print_prog_json(struct bpf_prog_info *info, int fd, bool orphaned,
+			    bool has_attach_type)
 {
 	char *memlock;
 
@@ -483,6 +508,9 @@ static void print_prog_json(struct bpf_prog_info *info, int fd, bool orphaned)
 	if (info->btf_id)
 		jsonw_int_field(json_wtr, "btf_id", info->btf_id);
 
+	if (has_attach_type)
+		show_expected_attach_type(info);
+
 	if (info->owner_prog_id)
 		jsonw_uint_field(json_wtr, "owner_prog_id", info->owner_prog_id);
 
@@ -532,7 +560,8 @@ static void print_prog_header_plain(struct bpf_prog_info *info, int fd)
 	printf("\n");
 }
 
-static void print_prog_plain(struct bpf_prog_info *info, int fd, bool orphaned)
+static void print_prog_plain(struct bpf_prog_info *info, int fd, bool orphaned,
+			     bool has_attach_type)
 {
 	char *memlock;
 
@@ -575,6 +604,9 @@ static void print_prog_plain(struct bpf_prog_info *info, int fd, bool orphaned)
 	if (info->btf_id)
 		printf("\n\tbtf_id %u", info->btf_id);
 
+	if (has_attach_type)
+		show_expected_attach_type(info);
+
 	if (info->owner_prog_id)
 		printf("\n\towner_prog_id %u", info->owner_prog_id);
 
@@ -589,6 +621,7 @@ static int show_prog(int fd)
 {
 	struct bpf_prog_info info = {};
 	__u32 len = sizeof(info);
+	bool has_attach_type;
 	int err;
 
 	err = bpf_prog_get_info_by_fd(fd, &info, &len);
@@ -597,10 +630,12 @@ static int show_prog(int fd)
 		return -1;
 	}
 
+	has_attach_type = !err &&
+		len >= offsetofend(struct bpf_prog_info, expected_attach_type);
 	if (json_output)
-		print_prog_json(&info, fd, err == -ENODEV);
+		print_prog_json(&info, fd, err == -ENODEV, has_attach_type);
 	else
-		print_prog_plain(&info, fd, err == -ENODEV);
+		print_prog_plain(&info, fd, err == -ENODEV, has_attach_type);
 
 	return 0;
 }
-- 
2.43.0

