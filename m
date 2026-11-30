Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039728;
	b=mQLVn5oCGeizPk+JPufMH/VdslV4AKRhh5Uz1JG2iv191si68SWeZWIxpoGU+73Fw/K6
	 HbGpB4p9qQofHORNPanisGd5YkOn/pOdlCVyXWo+KufxaxgQiyHG4zta+4I6jpp5iu54n
	 eUKf0+ui5Ru3GWnBA1j94sRAeuZynpGglHsAozNpSalpM0CI63O1TVQtH91cvFG17j1Lc
	 7KbMpCJSRFLj/mhFuWCKhkRPRYrCzSQ0+ZInrWzvgAmdf5JdyH2dBLY4OgVAPPrY3Is8h
	 eyIfnFW5FqmeV/Eo9QnLmGOBu5o+xvp2amxdRu6qUZTZgYdxXF3470n9TLCiIvvZWCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039728;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=egkyK84Sulk5E389QCRuMauAAGwHSkEoQBQ8jypqkyo=;
	b=AemUbLWLtRkNPpRQodplFTruC0NTknIsyOGoY+U+qareBrK+OCJn0t4rFT37L9fwj+in
	 xbd75xGoP4tdnIlVYGwT9Gv6zUsrHrLSRiY2qVmzvIMmTqKFFQpsTBV7dxFr4sbx0fhuK
	 aZvjadi0dazkJq1EmmO/liYFGBybwGXfEESTVoha/cIWCUT4XErbTvhlko6U+o1ZG8KdH
	 jVRrZ4SrQP7RUZa2l24zwvyJpTS87iBCcDupVnTU+gEBD3/uRpjhnVKK3zxEfPdeFdCvF
	 JlDZdW32yaiI7qMcIX55QJ7opBJR2N/8Bz7Wio6JYR+qc6cWKDfLz0FS4z944VoBrvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD31606A32C;
	Mon, 30 Nov 2026 11:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FD31606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: eafb0156ecb411f19a56ed5b684f684d-20261130
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NO_NAME, HR_CTE_8B, HR_CTT_MISS
	HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_DIGIT_LEN, HR_FROM_NAME
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NO_NAME
	IP_UNTRUSTED, SRC_UNTRUSTED, IP_UNFAMILIAR, SRC_UNFAMILIAR, SA_UNTRUSTED
	SA_UNFAMILIAR, SN_UNTRUSTED, SN_UNFAMILIAR, SPF_NOPASS, DKIM_NOPASS
	DMARC_NOPASS, CIE_BAD, CIE_GOOD, CIE_GOOD_SPF, GTI_FG_BS
	GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:cc12f4fe-98d6-46cd-a3bb-c80d0137e0cf,IP:10,
	URL:0,TC:0,Content:-25,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:cc12f4fe-98d6-46cd-a3bb-c80d0137e0cf,IP:10,UR
	L:0,TC:0,Content:-25,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:1bb5fabc9321bded7d207cb2676030a0,BulkI
	D:261130195523Y6GIIMPK,BulkQuantity:0,SF:19|38|66|72|78|102|127|153|865|89
	8,TC:nil,Content:0|15|50|99,EDM:5,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil,QS:
	nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,AR
	C:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: eafb0156ecb411f19a56ed5b684f684d-20261130
X-User: zhangminghui01@kylinos.cn
Received: from zmh-y9000p [(123.118.210.172)] by mailgw.kylinos.cn
	(envelope-from <zhangminghui01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 694949559; Mon, 30 Nov 2026 19:55:20 +0800
From: Minghui Zhang <zhangminghui01@kylinos.cn>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Cc: horms@kernel.org,
	dsahern@kernel.org,
	zhangminghui01@kylinos.cn
Subject: [PATCH net] selftests: nettest: reject out-of-range integer values
Date: Mon, 30 Nov 2026 19:55:12 +0800
Message-ID: <20261130115512.57185-1-zhangminghui01@kylinos.cn>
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

str_to_uint() narrows the unsigned long returned by strtoul() to int
before checking the requested range. That conversion is
implementation-defined for out-of-range values; on 64-bit systems, for
example, 4294967296 wraps to 0. A malformed or incorrectly generated
numeric argument can therefore make nettest run with a different DSCP
field, protocol, port, or timeout instead of failing, potentially
invalidating a test while it appears successful.

Keep the conversion result in unsigned long and perform error and range
checks before narrowing to unsigned int. Also require a trailing newline,
if present, to be the final character so the entire argument is consumed
as intended.

Found while building and auditing the network selftests. Without the fix,
./nettest -Q 4294967296 proceeds to the missing remote address check.
With the fix it reports "Invalid DS Field". Valid values such as 0, 255,
0xff, and a newline-terminated value still proceed to the following
validation.

Testing:
- Built nettest with USERCFLAGS="-Wextra -Werror".
- Checked valid and invalid decimal, hexadecimal, overflow, negative,
  empty, and trailing-data inputs for -Q.
- A loopback server/client transfer completed successfully.

Fixes: acda655fefae ("selftests: Add nettest")
Signed-off-by: Minghui Zhang <zhangminghui01@kylinos.cn>
---
 tools/testing/selftests/net/nettest.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/net/nettest.c b/tools/testing/selftests/net/nettest.c
index 1f5227f3d64d..4421beb76a13 100644
--- a/tools/testing/selftests/net/nettest.c
+++ b/tools/testing/selftests/net/nettest.c
@@ -625,24 +625,27 @@ static int set_dontroute(int sd)
 	return 0;
 }
 
-static int str_to_uint(const char *str, int min, int max, unsigned int *value)
+static int str_to_uint(const char *str, unsigned int min, unsigned int max,
+		       unsigned int *value)
 {
-	int number;
+	unsigned long number;
 	char *end;
 
 	errno = 0;
-	number = (unsigned int) strtoul(str, &end, 0);
+	number = strtoul(str, &end, 0);
 
 	/* entire string should be consumed by conversion
 	 * and value should be between min and max
 	 */
-	if (((*end == '\0') || (*end == '\n')) && (end != str) &&
-	    (errno != ERANGE) && (min <= number) && (number <= max)) {
-		*value = number;
-		return 0;
-	}
+	if (end == str || errno)
+		return -1;
+	if (*end != '\0' && (*end != '\n' || end[1]))
+		return -1;
+	if (number < min || number > max)
+		return -1;
 
-	return -1;
+	*value = (unsigned int)number;
+	return 0;
 }
 
 static int resolve_devices(struct sock_args *args)
-- 
2.53.0

