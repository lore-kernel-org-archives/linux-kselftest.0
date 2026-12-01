Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132266;
	b=HgNZdffhJ71GhB5sbabCAUFX1rG2VTBJ92xxplJVBxEXCAQ89OyfZQelKO//vQLO9rNQ
	 yxnWMQeX/YcUq3jeBQ8yKA7ylbjhaUbIuWl6Q6l5lX8vJuFjA+Hb3NTjChzAt6hzbivGo
	 0PKg6OIBEzmEpyjYY2swSK+4y7IfhJ02jRyw6JofyVqdpUaL/x9G/Vb1saBOO0JV9AiSn
	 B77GaVnrWbhNhY10GEOiF9E7F+7jYPLOTlRCwNcHsXgUQbigRMy3rG6fn8KS12FcHVpDs
	 Epq4to4VrsvWvLvh4yV1gw3mMJGm4pfaYGPhxetRlb14cn9uyHKniUOSxXFc49W/z8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132266;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dwRCQRnjelRtS+0oiZ4uzhOPX51OAqhT2W5bE1352RU=;
	b=Ili3vL+h0JXrT4pTIaekOsHjtCV3G52ihF3CmvXy15phsytW/TQyOns2OwOi/5t0VQjI
	 mWAKYtRrIm5XlzpINExBBHhQiWGvq1HIo1TwrVtWkA1dg/a8XT5yUkTQdlHNVdv88Fd38
	 FsDSPjSeJFmlSJs7hXXUua6N4AcH0s6yjJnt0xUNyy78Db1iuXM3m8ivN9EGgNr+p+EPM
	 FoAYXz+ZVnEFqBIsBzTu73lAtO8mSmUyD1PA8J8NRafR/rYoJX9StLC1k+2jxX5g3bknW
	 dxHqv5LnQOqAz+SmKC64Zjq3kTHG0hlHir2tm+PGYd6jx+7QErObPLMI7voHquGQlmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48B6606A339;
	Tue,  1 Dec 2026 13:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E48B6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 5d906fe4ed8c11f19a56ed5b684f684d-20261201
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:ecdc531b-7712-40e8-bee1-3b3a0d63dbdc,IP:10,
	URL:0,TC:0,Content:-25,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:ecdc531b-7712-40e8-bee1-3b3a0d63dbdc,IP:10,UR
	L:0,TC:0,Content:-25,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:e2b7241f35969b0137f43eedbde4ada7,BulkI
	D:2612012137389F37JDZ5,BulkQuantity:0,SF:17|19|38|66|78|102|127|153|865|89
	8,TC:nil,Content:0|15|50|99,EDM:5,IP:-2,URL:99|1,File:nil,RT:nil,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 5d906fe4ed8c11f19a56ed5b684f684d-20261201
X-User: zhangminghui01@kylinos.cn
Received: from zmh-y9000p [(123.118.210.172)] by mailgw.kylinos.cn
	(envelope-from <zhangminghui01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1862822701; Tue, 01 Dec 2026 21:37:34 +0800
From: Minghui Zhang <zhangminghui01@kylinos.cn>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>
Subject: [PATCH net v2] selftests: nettest: reject negative and out-of-range values
Date: Tue,  1 Dec 2026 21:37:29 +0800
Message-ID: <20261201133729.21727-1-zhangminghui01@kylinos.cn>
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
checks before narrowing to unsigned int. Reject a leading '-', including
after leading whitespace, because strtoul() otherwise negates the parsed
magnitude in unsigned arithmetic. This prevents negative magnitudes from
wrapping into the accepted range. Also require a trailing newline, if
present, to be the final character so the entire argument is consumed as
intended.

Found while building and auditing the network selftests. On x86_64,
without the fix, -Q 4294967296 and -Q -18446744073709551361 proceed to
the missing remote address check. On i386, -Q -4294967295 wraps to 1 and
does the same. With the fix these inputs report "Invalid DS Field". Valid
values such as 0, 255, 0xff, and a newline-terminated value still proceed
to the following validation.

Testing:
- Built nettest with USERCFLAGS="-Wextra -Werror" and with Clang.
- Checked decimal, hexadecimal, negative, whitespace-prefixed, overflow,
  empty, trailing-data, and newline-terminated inputs.
- Exercised the rewritten parser through -Q, -p, -P, -t, and MD5 prefix
  parsing.
- Runtime-tested the parser and loopback transfers with both x86_64 and
  ELF32 i386 userspace binaries.
- Negative and wrapped inputs also passed under ASan and UBSan on both
  word sizes.

Reported-by: Sashiko AI review <netdev-bot+sashiko@kernel.org>
Closes: https://lore.kernel.org/netdev/179612783154.3146.2116613211232217894@kernel.org/
Fixes: acda655fefae ("selftests: Add nettest")
Signed-off-by: Minghui Zhang <zhangminghui01@kylinos.cn>
---
v1: https://lore.kernel.org/netdev/20261130115512.57185-1-zhangminghui01@kylinos.cn/

Changes in v2:
- Reject negative inputs after optional leading whitespace before the
  strtoul() conversion.
- Test negative values, whitespace-prefixed values, and wrapped
  magnitudes that could otherwise map into the requested range.
---
 tools/testing/selftests/net/nettest.c | 28 ++++++++++++++++++---------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/net/nettest.c b/tools/testing/selftests/net/nettest.c
index 1f5227f3d64d..238e52ac32b9 100644
--- a/tools/testing/selftests/net/nettest.c
+++ b/tools/testing/selftests/net/nettest.c
@@ -17,6 +17,7 @@
 #include <netinet/in.h>
 #include <netinet/ip.h>
 #include <netdb.h>
+#include <ctype.h>
 #include <fcntl.h>
 #include <libgen.h>
 #include <limits.h>
@@ -625,24 +626,33 @@ static int set_dontroute(int sd)
 	return 0;
 }
 
-static int str_to_uint(const char *str, int min, int max, unsigned int *value)
+static int str_to_uint(const char *str, unsigned int min, unsigned int max,
+		       unsigned int *value)
 {
-	int number;
+	const char *p = str;
+	unsigned long number;
 	char *end;
 
+	while (isspace((unsigned char)*p))
+		p++;
+	if (*p == '-')
+		return -1;
+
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

