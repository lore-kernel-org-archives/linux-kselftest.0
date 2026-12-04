Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410945;
	b=4xBT0MbBOb6momAMzGrOU/RZDkyypWMUXedv0JkOjBNP0zIYBKNOPF/6jFDD8bh16JQ9
	 81bLkAxVbSuK0DzesPgTveytGmFzx6BYtSpFxWaQFrf8+TDnxKDU+FUkZSlvKDGZRbaxD
	 7VzJIn+5wJfzws0kGNx9YZzjHw31PG+dkNdaUWqDYcRnYHNCsRLEW64y5trq41eZ8l71o
	 NpMviUSAEoAZqIheINPpstSYJ+a2JVPZzMgMiLo1YgCBcDhjO1YpQAip8AxonyzeCclVU
	 LUGdiY8COaCDifBUeWpwJHxaB802gqwnOLqZDs0CdcpC0FlaDCOgC3kh/kXm0T2lBXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Td911GW/RuVeylqJZh+mg3PMQ4kx9/FZxzP7fXWcQL4=;
	b=BH11UpWpVta2hwmvJG38K0eOl8A3AemsYHMgYHyH8fOg99bdXLeOeRxFRwRUH4EFRiw6
	 N+7qpgn+q7iyrOzf7Xq4UaiK1dNwmUpcN8i0UXYtVExrXK6sUDQryk6jEehNxhThnicOl
	 +lxqn5UYLSaXU7pkZEfNbiO9pnTQpxi/F00wu8rOGt7s68g7eJqMZvmZPOL/emltw+7c/
	 X/MepK1Ynd2sLQO8FWJoiLC3BldvoQ61pjy2KdF+9U/JZnLBGmZSX27PG/zWQIhWC1gKO
	 NcJPvaOnjgKPTzx8rJLOhp2smBkm7luTdzW/BfbHZWV+Ko2qCAsicnR8fqNfbAW2mQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uthccVQn;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85630606A681
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 19:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85630606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uthccVQn
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5adf7eacdso314212c88.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 11:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410944; x=1797015744; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Td911GW/RuVeylqJZh+mg3PMQ4kx9/FZxzP7fXWcQL4=;
        b=uthccVQn0hFqHh7LOoHGCpy+JAtevkZSZt6rx8gsV/FIp04xZdQ9CFMohUecVoKhIm
         y43eZtm0JEATp06zddfg3MCFhLn+FetMlJ+PFV90vFLb3O02nw+ajtUNnu0rzZo4gamu
         AxZ4G9gfwQ+6LjxqnjhiSj9o5OtVMD7o417oFbcAltWRv2+jlwNCfxXDQkUA+09rp6xv
         Q1I/XUVCMI6SLAgdo+aaaMtRoOqhpWdbsdi+u6JIkLiAWQEqzGlAaewN9svGbb0eM6eu
         bpazYpMQ7/FUY5q329RTiJftN4cbmlAJCDUpfeCZzV4l7OxZKaDFZK7litZ/RN0XUxKu
         H/Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410944; x=1797015744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Td911GW/RuVeylqJZh+mg3PMQ4kx9/FZxzP7fXWcQL4=;
        b=t6QmcMYrFeZtjelw5sLWp8YbKt17AaAXGz2NNy/OmlLhBOMUSQO23II5zHt16JiD0K
         SvFEF6UlTBs1xORmkKssMcP27u21d4a6I3/UiBCbubWZHDehl7wWy7kuaRAle0QyO+CS
         O4zS5dyTX/5XPiooi+wcQ3CvzelmMb734nYNBxNqdULCqmgIOd39nWfBrbO39NiEBAGq
         JPHrE+oMIUeEWHiQnIQI043PxzVT7NtMVKlVguAYwzF7SLPwEmP0TS8YJTpax2+FhMQD
         opYggSXn/YFtCI9fPES6EB3E8A9x975kzvTFTzMDtPmWk0nAMc1EWue31VXL1Eg94R/x
         IsLQ==
X-Forwarded-Encrypted: i=1; AL+hErGy+EmGhTbAyz67h9TFANr0kHMEH9+p2dc1NPZ2F5rWQrDt7OsSP0uttukklKD3DwpngruIFIa1LW3KQo4aa80=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDk5qUgHxC+QlmDLX0Hg/trYlvqf/9orKtCtynPfe2XAfRuNch
	2Z3bPM44JD1uQ+YoLow2nP1OcFeODoILS7/Vg3mKyQzv3c1PdwSGO5FU
X-Gm-Gg: AZFdTZexYGfthY0URV7TN1zcgnLJBBWC38ejkFO/Pku+IIz+NnTO8jgm4X1khA3vjMi
	ZK6uaQkv65N9EO3lyi4VZF3SZqao97nLoeK8FeP4UP1ja8cw3fX9ad/8ejXU4TP27E9BjForm0o
	tyJif5Q2wosUos4JNivD209/HMMjM1VSyKlMUArTnJ2OTMpxp5GZ4ls2/eu0NhQsPrIF3DtVV+n
	bi7Z8VqywYhvVIddtbMEOb2eXMurmATjIZst6e3jBkUmB1UncfUM96MaBGEHn8Tsv4RZTYtHUCm
	qdIhs0zI6fLXNjPcXv9xUEkWIbGGm3PBTVS17sdyv2zW9Ftkq3o6keYgcF6xTllDcvpg66SFnQ6
	vuDBClkypoz9QWSMtTSEDm4k0IcbxrWTJ63HhSb13jnf9S6C8Trt4C0pOcicakbO9UR6+/+/6zp
	BhV2AHddL73MASkz3HRYxhYcP/YwRlOoYlDAZTnz1EVqta8Xr2PCuauTGH/JNVBxv/vKDTp9TZ2
	dxTpUKpedsZ153ywcKf5uEVBZUWgfacAZzNx15s99kB3odhqWVS2lsDOzt4IFGaJXannMDbpQmI
	DJvvT5FS+fItaMulBl8/bYfWBY2XaoYzyd6OZJ0Wfd0RwGAoE8Fi1Wk+cKMIGU+glASixLLv633
	zgM1Sl3zUHi23o9NUOHIBlTSJI4Nk
X-Received: by 2002:a05:7300:7c02:b0:387:4a97:57a7 with SMTP id 5a478bee46e88-3875214224dmr3815846eec.22.1796410943543;
        Fri, 04 Dec 2026 11:02:23 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:ac2:3b38:fcf4:51a7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm10616966eec.25.2026.12.04.11.02.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:02:23 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	jiri@resnulli.us,
	jhs@mojatatu.com,
	shuah@kernel.org,
	donald.hunter@gmail.com,
	ast@fiberby.net,
	toke@redhat.com,
	liuhangbin@kylinos.cn,
	j.koeppeler@tu-berlin.de,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH net-next v11 2/4] selftests: tc-testing: add fq_pie per-flow class stats test
Date: Sat,  5 Dec 2026 00:31:41 +0530
Message-Id: <20261204190143.633361-3-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204190143.633361-1-hemendranaik@gmail.com>
References: <20261204190143.633361-1-hemendranaik@gmail.com>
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

Add tc-testing case 83c0: build a TBF + fq_pie hierarchy on $DUMMY, push
traffic through it with ping, and verify that 'tc -s class show' reports
an fq_pie class.

The per-flow counters themselves (prob, delay, deficit) are printed with
the companion iproute2 change, "tc: fq_pie: add support for printing
per-flow PIE statistics"

Signed-off-by: Hemendra M. Naik <hemendranaik@gmail.com>
Signed-off-by: Vishal Kamath <vishy0777@gmail.com>
Signed-off-by: Mohit P. Tahiliani <tahiliani@nitk.edu.in>
---
 .../tc-testing/tc-tests/qdiscs/fq_pie.json    | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
index 229fe1bf4a90..15b2667285eb 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
@@ -40,5 +40,32 @@
         "matchPattern": "qdisc fq_pie 1: root refcnt [0-9]+ limit 1p",
         "matchCount": "1",
         "teardown": ["$TC qdisc del dev $DEV1 handle 1: root"]
+    },
+    {
+        "id": "83c0",
+        "name": "FQ-PIE class stats accessible via tc class show",
+        "category": [
+            "qdisc",
+            "fq_pie"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$IP link set dev $DUMMY up || true",
+            "$IP addr add 10.10.11.10/24 dev $DUMMY || true",
+            "$TC qdisc add dev $DUMMY root handle 1: tbf rate 8bit burst 100b latency 100ms",
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 2: fq_pie limit 100 flows 1",
+            "ping -c 50 -i 0.001 -W 0.01 -s 56 10.10.11.11 -I $DUMMY > /dev/null 2>&1 || true"
+        ],
+        "cmdUnderTest": "$TC -s class show dev $DUMMY",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -s class show dev $DUMMY",
+        "matchPattern": "class fq_pie 2:[0-9]+ .*prob .*delay .*deficit",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY handle 1: root",
+            "$IP addr del 10.10.11.10/24 dev $DUMMY || true"
+        ]
     }
 ]
-- 
2.34.1

