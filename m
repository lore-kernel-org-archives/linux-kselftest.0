Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895021;
	b=zX7AcPDio2eTsuq3Xtdj03TzYsT0KZV71br4LjMIACGj2fW5HPovV4jAAVbLLVmwQDqb
	 +5zWtff+wFQK/KjWEwED7qVPvIBNqlBWVcQmEaU4IqgUMzgC6JSmDNz7iQz/oURe1hWOX
	 OhXRE3mPY5KfjO3kYTJ+MGv92ngIUlj8WC1DOtf0lLgPEN5l+wCF/kiHDbdnRlVUmUK0B
	 yFQzGdP7IYBeko+GDWXWBCCdCFYu8FfzdG70r4lQsBIQDEl9Lutx/ugqgXpFrvF1IBMpY
	 2oLD98HSoT9+vtelDcVes2Smucgq1cMKCYMIMj20Bi2AKNiersyUr5gekYnXDroxqwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sbur80zjLBfFa2f84VyyYlcj0gafDrWQuWqbA3I/DrU=;
	b=RIabSl2Taj6JbzBV1IAa/RF/oHSTUIoZT07GxLyvqVdqjFRq8Nju3N04Cl6NZZZB7SVf
	 BNC3+LNCFzqXvjO8amsTPK7vCa0o6SKX7rooRy3bPPZLJgnb2cEzZv3zVpPw4bpNIkd6t
	 yM11kzB2vZJslxAjKHX/dSLfh3X2TKDGpmCm0KUeaOQew1FeVC/jUxkphKJloENqcZ+NW
	 MX0pAdjdcmM4jXVaGxeTfS59S97e7dSZivwda4HQgcpT6xo8ZtwVsmNQ+gLrc/KJkqOFN
	 l6ukNBTd9hqxTfLduGNqgvHuDv3i289Kcg9kJcR0f90gytvy7gtOoEUkTN3Lpfm9VdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBuwRlq1;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E3E606A69B
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 23:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22E3E606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBuwRlq1
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so137390a12.1
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 15:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895021; x=1798499821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sbur80zjLBfFa2f84VyyYlcj0gafDrWQuWqbA3I/DrU=;
        b=tBuwRlq1YivgUNaZ/d4ncWTaKxOr/Sa7l5r69WES8m+Y21M3t44uFOS60QQ9TFRNS6
         WktTTd1pjUEZnRO0YQ06rxekAnHappuEHvYpFJkZMHvtxn/BRyT1+5syzxakOW6N+Nkr
         n243YvqjgOXn8uWyOA3QuG9c6NcQU4e3TjViAyUFePAwFFxaKm5iVQkwTEkuACaZxDNu
         o0CNONnmpKzNxYvQDrIDlJ3pSmwU8MocGaokBRS/F8Hj6TIwckadFNO70jxFL8GkJ6cd
         EnwHuOKF4ZbUzkIYKSaKm8+V6qxAvv3uPhSOAiZhGcCn1EuMo6txfNtKoaqy3xPB51fG
         9OWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895021; x=1798499821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sbur80zjLBfFa2f84VyyYlcj0gafDrWQuWqbA3I/DrU=;
        b=u4oJPty2coMNBmnzuNrJImMSqMN28Tt51llG9RVEnJ0Y7gRB9/wPpkBfr4b2ITioAp
         ytJkFgk2VGMtRxsR2tb7xLTFG4lToQ56RY73pDwZhaBsoPvwviu+etBbjq6SYCiRPhzF
         Y4UKUuucbY8XNhgoVtgdAlqjMpHs/yP8aOlTxo3eedKuJ0oWPtRhIFbdsRizsxvscFm4
         5B9pgxE3LbNzlAROCLZIaUiz42y6KKLCmAfXyUwSw3G6AowDaO8cWm6HfLcub9j/QdIf
         7jgcerjh5OcQQ2r5F3jvXY75bVJ9ezOQrUf8A4TJ+vrwZsHUP9ZnYZwV73t9ZOfRp54y
         UNbw==
X-Forwarded-Encrypted: i=1; AL+hErGpz0r3qozJ+tLU2QF3m0wI7BgIq9UoH9LlXrLdR4YWlray7sndFxjoiO8sAG9Dpa0ho5bjtZOBWirNO3sVzLY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxxFVj7FRWpj75UbLk9KwAtOeUl2kFCH+lpbF0ja0/AUAXH1fP
	6OmfvHK+VEMHMY8LxPk2esJPPELOMt4XJcuUhOCwwQDuwincc95kuRgd
X-Gm-Gg: AZFdTZe74DtF9uOb231sqX8myZPSSWaauxB7w5rHz9E6GvAI23IzKE7DAMru0Tlz3yd
	fvre5J04UmXMDor1DPhEEd7xAtcdNmWCnoPvNgb7GnGZqu97KoCDvXX6yW+H0t9YLPe/zSqaMGq
	8P+m28kp/opU9aNhPFrVFYtlnhEsNBKRauOKnf+CurpQSaIoNib6NezhYTAswrhym4YInPWpc1I
	AJfaDzdWoVxJJ/NRcsZyz9wRjupG8OHtZRWZ/DAK53cjpL7j3tWt8T8qbhTtd9eNzG89qcXN7fW
	igdqnQkEom0pwrBdXyAmvv/vopVJF+lvWMrV8CuJ8JLAeh2XWOY9zWDwJr/UZJPidRGq4gmzPZn
	nCS/uzEGgZvskdHaWyDyapoLt2oisIezh9Awf+nete/YqRQlNB1klYlRdEmHwTpDZPAChFqJBal
	pwbceMAzSqmQDQYv0odSjVCPWiO7nS2LAStA5qP6B4VbPSAgGbusAMK3D0VUprVPizyC3PZBfGF
	TsqIlqcO+Q1HabmtWxyJ1tAaV73ZQHC5sXaqRL/QvEU2B9RaZ52Z9vWdc9GkjQl7250cF5NhfdX
	512rO+1qpnkjWzbMos4yHRiHlLrJIT45OsmTA7ztzTL/YtluN76h7Fml0Id4SHPP4TaHP/UBgeJ
	uTJIQHwOJ/+pYKtcYou/kcLq3PZUcBqM8brBcqOoT+Ipv48OCF5mwQ0cEQg==
X-Received: by 2002:a05:6372:45a6:b0:3fa:fbcc:edf8 with SMTP id adf61e73a8af0-430daddbd7amr212670637.2.1797895020572;
        Mon, 21 Dec 2026 15:17:00 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm6872530a12.24.2026.12.21.15.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:17:00 -0800 (PST)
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
Subject: [PATCH bpf-next 3/6] bpf: Give ranges to __sk_buff fields read from narrower fields
Date: Mon, 21 Dec 2026 15:16:40 -0800
Message-ID: <20261221231643.4148390-4-priya13swarn@gmail.com>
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

bpf_convert_ctx_access() reads several __sk_buff fields from narrower
sk_buff fields: pkt_type is masked with PKT_TYPE_MAX, vlan_present is 0 or
1, and queue_mapping, protocol, vlan_proto, vlan_tci and tc_index are
16-bit loads. The verifier checks the program before the rewrite and gives
these reads the range of a u32:

  u8 table[8];
  SEC("tc")
  int f(struct __sk_buff *skb)
  {
          return table[skb->pkt_type];      w1 = *(u32 *)(r1 + 4)
  }                                         r2 += r1
                                            w0 = *(u8 *)(r2 + 0)

The read of table[skb->pkt_type] is rejected: pkt_type is unbounded.

Let is_valid_access() give the largest value of a scalar read in a new
field of bpf_insn_access_aux, max_value, and have check_mem_access()
bound the register with it, as it does for a return value.
bpf_skb_is_valid_access() sets it for the fields above; it is shared by
every program type that reads __sk_buff through bpf_convert_ctx_access().
A narrow read of such a field gives no larger a value. A sign-extending
read is left unbounded.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 include/linux/bpf.h   |  1 +
 kernel/bpf/verifier.c |  7 +++++++
 net/core/filter.c     | 23 +++++++++++++++++++++++
 3 files changed, 31 insertions(+)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 9530379258f..c5c545c6b6a 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1207,6 +1207,7 @@ struct bpf_insn_access_aux {
 	u32 mem_size;
 	struct bpf_verifier_log *log; /* for verbose logs */
 	bool is_retval; /* is accessing function return value ? */
+	u32 max_value;	/* scalar read: largest value it gives, 0 if unknown */
 };
 
 static inline void
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index d78bd74afd2..24f524e0d18 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -7947,6 +7947,13 @@ static int check_mem_access(struct bpf_verifier_env *env, int insn_idx, struct b
 				if (err)
 					return err;
 			}
+			if (info.reg_type == SCALAR_VALUE && info.max_value &&
+			    !info.is_ldsx) {
+				err = __mark_reg_s32_range(env, regs, value_regno,
+							   0, info.max_value);
+				if (err)
+					return err;
+			}
 		}
 
 	} else if (reg->type == PTR_TO_STACK) {
diff --git a/net/core/filter.c b/net/core/filter.c
index dd154bd9209..b655fb9094b 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -9214,6 +9214,28 @@ lwt_seg6local_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
 	}
 }
 
+/* Largest value a read of a __sk_buff field gives, for the fields that
+ * bpf_convert_ctx_access() reads from narrower ones; 0 if not known.
+ * A narrow read of such a field gives no larger a value.
+ */
+static u32 bpf_skb_field_max(int off)
+{
+	switch (off) {
+	case bpf_ctx_range(struct __sk_buff, pkt_type):
+		return PKT_TYPE_MAX;
+	case bpf_ctx_range(struct __sk_buff, vlan_present):
+		return 1;
+	case bpf_ctx_range(struct __sk_buff, queue_mapping):
+	case bpf_ctx_range(struct __sk_buff, protocol):
+	case bpf_ctx_range(struct __sk_buff, vlan_proto):
+	case bpf_ctx_range(struct __sk_buff, vlan_tci):
+	case bpf_ctx_range(struct __sk_buff, tc_index):
+		return U16_MAX;
+	default:
+		return 0;
+	}
+}
+
 static bool bpf_skb_is_valid_access(int off, int size, enum bpf_access_type type,
 				    const struct bpf_prog *prog,
 				    struct bpf_insn_access_aux *info)
@@ -9274,6 +9296,7 @@ static bool bpf_skb_is_valid_access(int off, int size, enum bpf_access_type type
 			bpf_ctx_record_field_size(info, size_default);
 			if (!bpf_ctx_narrow_access_ok(off, size, size_default))
 				return false;
+			info->max_value = bpf_skb_field_max(off);
 		}
 	}
 
-- 
2.53.0

