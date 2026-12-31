Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798754846;
	b=uysAZGSjMFgDG1Xw9Qav4ykYUkXmEfC3st1ZMHNHW2N1AHKCtdxj9t4g0Nf+ZQKUB+Nw
	 vfCcZyohkIMFDbr43le46YhI+8LaDw1TKgTKKDIF1mCr3zRxGK2OaeKsb9TM2CpZnMl71
	 4Q/Fx6vOxTxqYKl68ahkgS07dQyMa+4wQ5pIuZW3OeZF+ziUJCuCm+1r8gbTTCN8TH2hz
	 /5/OtFVlWv7BQrPpWBeUpbEyvNOWPIqpBi/iuf9bfw/MBn0+9WsLVmYxgVMvoS40Npxxq
	 YhoOjRRSXZe24hBLT7vzA3O7ECiSs/DiIijjZYAhcuTvuphMRi+zo/Stj04fw9q5ngQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798754846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WZedqmPCKc+rH1aZP0dcgfUr3RMYC9A0B99Ny8bFWYg=;
	b=3XqqZUVSXXphs1cy9cLPh5JN9zMm+wz0OZg3cXLoMPtsma78NvgiXMiYK86W5TqRGVvV
	 uSontMDCR26zpAvqZe1mkPZfWBSK3ER3/AeXC1+jgpZXdBJhwbqodi2snDGGaGo3YpIAI
	 U8LTLylAIbgHPvXrMgpx0Ipiu2kJNphW6qcNhOQN5vWDOJffxBzbMdAbj4DdkPBQNLakG
	 gkAKGh6UV1LsPuqYPOEkKeDoZbcfDLkjtbHq3IodCVyNqhE3wFH5d/lEFhbOSvOyNw1R3
	 7jwaXq4PBz4mogk0Np/60PjgCQDi1Jw4euMpM8tMZMtgzELkP2Nfs9qy2ieGvQjg9aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b="BJ/WVP+Z";
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D585606A689
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 22:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D585606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=BJ/WVP+Z
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso5357489a91.2
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 14:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798754845; x=1799359645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WZedqmPCKc+rH1aZP0dcgfUr3RMYC9A0B99Ny8bFWYg=;
        b=BJ/WVP+ZOqr3OEOORY+b3+EkRtsdo+/YILbknHooe9TVjnXeZFTb30pCulP06pMlWP
         AsR+T6+1pMLV56iElojH/lSSXP9luYkjO15+0j/mXjD0J8T36pBOPPvTuTTYw5LxpGgc
         W71AC8fAiyDhctnrW+D3yy+8Tn1PT3RtBxV+XdXUtozPZn4v16tnYmlJHup3yG/GhhAH
         lV40dS9jm0utkUH3Hdutv+GIAQbGNzUda/kh+OjqltW3/MXah1eVg4t+P18JnrHdv84v
         5G22+YuJFPRLnAwv5KvvqmTEoPXBdHLvO2e2xWK6UpYrbwLEEShC3uyOoCZypg0l28yk
         ozvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798754845; x=1799359645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WZedqmPCKc+rH1aZP0dcgfUr3RMYC9A0B99Ny8bFWYg=;
        b=UyNAmO76D2NyAOOkfK9KUGc2HmK/AHgHqtguFHNHAi1jWNiEZYm33bGMShAhvD5kZL
         JsAZRQ7aVPzv1BjNm9cwmtN4z2pgvfCclLH1xjhMrSMfW0ArE5joQzV8sWTRTsD31sMJ
         VQ6/MFcKohxwUFxPYKsEV35I4yp7RV/mzNqgTR4TgSHftntB7mQtKbxRFd71mZ85tFOO
         rzMGq5eQIZYs6JVRawE/M4FL9DgQk1ACSCZQmsdHh8irvEg63DCZR6mvPeQDWmOBetkQ
         sN9wZGss2ZD3NYuuz+kTyxTGhMoF39eQdAvPQXeTIpJbN/2vMaPLj3rJhiijnyGU1ODf
         Ey0Q==
X-Forwarded-Encrypted: i=1; AL+hErHlJUmo9M6lKNXCORo/OYUCiwA6zJDo+ecD8v4hsLqSf991mtY8I7zYtD3yssSgV7fv2TEyOuuI9AUjFUBWMxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4EiXjjlPAtTPMhD2qRVRtQecSZnBE0ptdo+w9vjM4UlQmLUs4
	A29IsYSwreqvhtwAD76l5p0j0ikUkIRIMKtzvHlTPI9gTmrXCwQM997hVr4Yc3Q0lcTU/thPhpM
	gPc7C4wU0Rjv5Q+yaCHDDufbJ8DfJcJQK/foFNYD2IYFDJnFtfSEN
X-Gm-Gg: AZFdTZdIZ+2q1seI3ulCONX20WgXgU6544nGJkOGBzhCkrIV7JjhzIzN8tb7y7d2KBJ
	ZIVPnkZg130fV2vLQxwCLJh4wNCrlbmXxq0LqXsYErB1E/mMoqpB+Ws2Uyik4/l7im/v0vmASX7
	zRGEb0x5wZYh/2tRLCgRrCmdktCSh3MAwUOKtnhL07SSW6twZM1vhsb/NqtOI+Ud7FN1Huw8Imw
	VLWimjFGNPcGuFHukPi7Fwr8YgQTXR5RiskPPWWcslb+Z+RP+kV1CyIMil1TX63JesZNH6ewq69
	jyUhRD9+TOYhDV98x8MzNOFvH+LWJi4mFIAUi0G4M7PQrPN2Yr/khRGzRzNOXgbczT9oPQ4/ooC
	pMKcMNvM0QkY26vZGQsG6ktV5+BDQAQ==
X-Received: by 2002:a17:90a:1057:b0:3bb:bc2d:9a39 with SMTP id 98e67ed59e1d1-3bbbc2d9ecamr16699386a91.5.1798754844918;
        Thu, 31 Dec 2026 14:07:24 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b0d4f4aasm27569800a91.4.2026.12.31.14.07.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:07:24 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 0FECA40115;
	Thu, 31 Dec 2026 15:07:24 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 0CEC4DC08EA; Thu, 31 Dec 2026 15:07:24 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	Shuah Khan <shuah@kernel.org>
Subject: [PATCH net v6 09/10] selftests: net: tls_hw_offload: run small_buf for 1000 echoes
Date: Thu, 31 Dec 2026 15:03:46 -0700
Message-ID: <20261231220634.2990932-10-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231220634.2990932-1-rjethwani@purestorage.com>
References: <20261231220634.2990932-1-rjethwani@purestorage.com>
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

On mlx5, 100 echoes of 512 bytes can finish before the NIC arms its RX
rule and resyncs. The test then fails with rx_tls_decrypted_packets=0
despite a successful echo.

Raise the client's echo count to 1000. On a CX9 pair the NIC decrypted
944 packets instead of 0 to 13, and runtime rose from 31 to 59 ms.
All 13 cases passed in ten consecutive runs.

Fixes: ec7b283e11e4 ("selftests: net: add TLS 1.2 hardware offload tests")
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 .../selftests/drivers/net/hw/tls_hw_offload.py    | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
index 22ab9a51807c..e966aa99b6d5 100755
--- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
+++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
@@ -235,7 +235,8 @@ def verify_tls_counters(stats_before, stats_after, is_dut, hw_directions=()):
 
 def run_tls_test(cfg, cipher="128", tls_version="1.2",
                  buffer_size=None, random_max=None, ipver="4",
-                 record_type=None, pause=None, cap_rto=False):
+                 record_type=None, pause=None, cap_rto=False,
+                 num_iterations=None):
     """Run the TLS offload test.
 
     The DUT runs the TLS client and the remote runs the echo server.
@@ -288,6 +289,8 @@ def run_tls_test(cfg, cipher="128", tls_version="1.2",
         client_parts.append(f"-r {random_max}")
     elif buffer_size:
         client_parts.append(f"-b {buffer_size}")
+    if num_iterations:
+        client_parts.append(f"-n {num_iterations}")
     if record_type:
         client_parts.append(f"-t {record_type}")
     if pause:
@@ -357,14 +360,16 @@ def test_tls_offload(cfg, cipher, tls_version, ipver):
 
 
 @ksft_variants([
-    KsftNamedVariant("small_buf", 512),
+    KsftNamedVariant("small_buf", 512, None, 1000),
     KsftNamedVariant("large_buf", 2097152),
     KsftNamedVariant("random_buf", None, 8192),
 ])
-def test_tls_offload_sizes(cfg, buffer_size=None, random_max=None):
-    """Echo-mode TLS 1.2 across a range of buffer sizes."""
+def test_tls_offload_sizes(cfg, buffer_size=None, random_max=None,
+                           num_iterations=None):
+    """Vary echo sizes, giving small_buf time for RX setup and resync."""
     run_tls_test(cfg, cipher="128", tls_version="1.2",
-                 buffer_size=buffer_size, random_max=random_max)
+                 buffer_size=buffer_size, random_max=random_max,
+                 num_iterations=num_iterations)
 
 
 @ksft_variants([
-- 
2.50.1

